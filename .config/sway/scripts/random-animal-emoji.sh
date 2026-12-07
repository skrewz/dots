#!/usr/bin/env bash
# Type a randomly-chosen animal emoji into the focused window via wtype.
# Bound in Sway to $mod+Shift+period, sibling of the bemoji picker on $mod+period.
# wtype usage ("xdotool type for wayland"): https://github.com/atx/wtype

if ! command -v wtype >/dev/null 2>&1; then
  notify-send -u critical "random-animal-emoji" "wtype is not installed — try: sudo apt install wtype"
  exit 1
fi

# Single-codepoint, emoji-presentation-default animals only, so each one types
# and renders as an emoji without depending on variation selectors or ZWJ joins.
animals=(
  🐶 🐱 🐭 🐹 🐰 🦊 🐻 🐼 🐨 🐯 🦁 🐮 🐷 🐸 🐵
  🐔 🐧 🐦 🐤 🦆 🦅 🦉 🦇 🐺 🐗 🐴 🦄 🐝 🐛 🦋
  🐌 🐞 🐜 🦗 🦂 🐢 🐍 🦎 🦖 🦕 🐙 🦑 🦐 🦀 🐡
  🐠 🐟 🐬 🐳 🐋 🦈 🐊 🐅 🐆 🦓 🦍 🐘 🦏 🐪 🐫
  🦒 🐃 🐄 🐎 🐖 🐏 🐑 🐐 🦌 🐕 🐩 🐈 🐓 🦃 🐇
  🐀 🐁 🐒 🦔
)

emoji="${animals[RANDOM % ${#animals[@]}]}"

# wtype 0.4 hands out keycodes in order of first use, starting at keycode 1:
# the physical Escape key. QtWebEngine (qutebrowser) reports an emoji typed
# there as an Escape press (keyCode 27) and inserts nothing, so tap Shift
# first to take that slot and move the emoji onto the next one. wtype 0.5
# keeps literal text off control keys (https://github.com/atx/wtype/pull/77),
# after which the Shift tap can go.
wtype -k Shift_L "$emoji"
