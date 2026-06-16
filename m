From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: adding libxcursor
Date: Tue, 16 Jun 2026 21:20:48 +0000
Message-ID: <531540.c4723749792@nixpkgs.nixlore.dev>
In-Reply-To: <531540@nixpkgs.nixlore.dev>
References: <531540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531540#issuecomment-4723749792
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
xkbcommon: ERROR: [XKB-338] Couldn't find file "symbols/custom" in include paths
xkbcommon: ERROR: [XKB-338] 1 include paths searched:
xkbcommon: ERROR: [XKB-338] 	/usr/share/X11/xkb
xkbcommon: ERROR: [XKB-661] Couldn't process include statement for 'custom'
xkbcommon: ERROR: [XKB-769] Abandoning symbols file "(unnamed map)"
xkbcommon: ERROR: Failed to compile xkb_symbols
xkbcommon: ERROR: [XKB-822] Failed to compile keymap
[549770:549846:0616/232008.039422:FATAL:xkb_keyboard_layout_engine.cc(640)] Keymap file failed to load: custom
/nix/store/ajlbj9mrf8qcqmrxvh8z6sz98wkndm00-plex-desktop-1.112.0/Plex.sh: line 50: 549770 Trace/breakpoint trap      (core dumped) "$BASE_DIR"/bin/Plex "$@"
```
Oh this package really do not like my custom layout :eyes:
