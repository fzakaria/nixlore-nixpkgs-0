From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kguiaddons: fix darwin build
Date: Tue, 29 Jul 2025 15:29:04 +0000
Message-ID: <429372.c3133041322@nixpkgs.nixlore.dev>
In-Reply-To: <429372@nixpkgs.nixlore.dev>
References: <429372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429372#issuecomment-3133041322
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429372`
Commit: `0001599a04fca66c18487900460cf2ee8b4059a4`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- kdbg

  :white_check_mark: 20 packages built:

- flameshot
- ktextaddons
- libsForQt5.kbookmarks (plasma5Packages.kbookmarks)
- libsForQt5.kbookmarks.dev (plasma5Packages.kbookmarks.dev)
- libsForQt5.kconfigwidgets (plasma5Packages.kconfigwidgets)
- libsForQt5.kconfigwidgets.dev (plasma5Packages.kconfigwidgets.dev)
- libsForQt5.kguiaddons (plasma5Packages.kguiaddons)
- libsForQt5.kguiaddons.dev (plasma5Packages.kguiaddons.dev)
- libsForQt5.kiconthemes (plasma5Packages.kiconthemes)
- libsForQt5.kiconthemes.bin (plasma5Packages.kiconthemes.bin)
- libsForQt5.kiconthemes.dev (plasma5Packages.kiconthemes.dev)
- libsForQt5.ktextwidgets (plasma5Packages.ktextwidgets)
- libsForQt5.ktextwidgets.bin (plasma5Packages.ktextwidgets.bin)
- libsForQt5.ktextwidgets.dev (plasma5Packages.ktextwidgets.dev)
- libsForQt5.kxmlgui (plasma5Packages.kxmlgui)
- libsForQt5.kxmlgui.bin (plasma5Packages.kxmlgui.bin)
- libsForQt5.kxmlgui.dev (plasma5Packages.kxmlgui.dev)
- libsForQt5.qqc2-desktop-style (plasma5Packages.qqc2-desktop-style)
- libsForQt5.qqc2-desktop-style.bin (plasma5Packages.qqc2-desktop-style.bin)
- libsForQt5.qqc2-desktop-style.dev (plasma5Packages.qqc2-desktop-style.dev)

---

Error logs: `aarch64-darwin`

kdbg
<pre>-- Installing: /nix/store/ygmnnrsczjihg17nshzpmcsvj69ja66r-kdbg-3.1.0/share/locale/sk/LC_MESSAGES/kdbg.mo
-- Installing: /nix/store/ygmnnrsczjihg17nshzpmcsvj69ja66r-kdbg-3.1.0/share/locale/sr/LC_MESSAGES/kdbg.mo
-- Installing: /nix/store/ygmnnrsczjihg17nshzpmcsvj69ja66r-kdbg-3.1.0/share/locale/sv/LC_MESSAGES/kdbg.mo
-- Installing: /nix/store/ygmnnrsczjihg17nshzpmcsvj69ja66r-kdbg-3.1.0/share/locale/tr/LC_MESSAGES/kdbg.mo
-- Installing: /nix/store/ygmnnrsczjihg17nshzpmcsvj69ja66r-kdbg-3.1.0/share/locale/zh_CN/LC_MESSAGES/kdbg.mo

Builder called die: Cannot wrap '/nix/store/ygmnnrsczjihg17nshzpmcsvj69ja66r-kdbg-3.1.0/bin/kdbg' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/hj476081b108i8q198hslnyahlcxxh89-make-shell-wrapper-hook/nix-support/setup-hook
227 wrapProgramShell /nix/store/hj476081b108i8q198hslnyahlcxxh89-make-shell-wrapper-hook/nix-support/setup-hook
222 wrapProgram /nix/store/hj476081b108i8q198hslnyahlcxxh89-make-shell-wrapper-hook/nix-support/setup-hook
277 _callImplicitHook /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
294 _eval /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
233 runHook /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
1616 installPhase /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
1776 runPhase /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
1817 genericBuild /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh
</pre>
