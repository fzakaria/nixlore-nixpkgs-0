From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngquant: vendor Cargo.lock and regenerate it in updateScript
Date: Sun, 06 Dec 2026 14:37:25 +0000
Message-ID: <598198.c7459149816@nixpkgs.nixlore.dev>
In-Reply-To: <598198@nixpkgs.nixlore.dev>
References: <598198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598198#issuecomment-7459149816
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598198`
Commit: `651eb4fe7b2f52c644ef2a6d2294f2ecd0aead30`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- chatty

  ❌ 2 packages failed to build:

- aurral
- scantpaper

  ✅ 125 packages built:

- akira-unstable
- appstream-glib
- authenticator
- bella
- bada-bib
- amberol
- audio-sharing
- apx-gui
- cheese
- collector
- conjure
- coulr
- cozy
- cpupower-gui
- curtail
- daikhan
- design
- dippi
- discourse
- discourseAllPlugins
- drawing
- dynamic-wallpaper
- eartag
- exercise-timer
- eyedropper
- flowtime
- footage
- fractal
- fragments
- germinal
- celluloid
- gnome-decoder
- gnome-extension-manager
- bottles-unwrapped
- gnome-klotski
- gnome-firmware
- gnome-multi-writer
- gnome-network-displays
- gnome-obfuscate
- gnome-podcasts
- gnome-screenshot
- gnome-secrets
- gnome-solanum
- gnome-tour
- goodvibes
- halftone
- gnome-music
- gftools
- ibus-engines.hangul
- image_optim
- jetbrains-mono
- junction
- kooha
- livecaptions
- livi
- lollypop
- iotas
- bottles
- field-monitor
- lxi-tools-gui
- martian-mono
- mediawriter
- mission-center
- mopidy-argos
- mousai
- nanoemoji
- gnome-frog
- nucleus
- noto-fonts-color-emoji
- openmoji-black
- openmoji-color
- overskride
- oversteer
- paleta
- ocrmypdf
- parlatype
- passes
- peek
- pigment
- piper
- pithos
- pngquant
- poliedros
- portfolio-filemanager
- hikounomizu
- lutris-unwrapped
- python313Packages.nanoemoji
- python313Packages.gftools
- python314Packages.gftools
- python314Packages.nanoemoji
- python313Packages.ocrmypdf
- python314Packages.notobuilder
- recordbox
- python314Packages.ocrmypdf
- rewaita
- rnote
- resources
- schemes
- setzer
- serenityos-emoji-font
- snoop
- spedread
- speedtest
- spot
- srain
- stockpile
- swaysettings
- tailor-gui
- tangram
- signal-desktop
- teleprompter
- tuhi
- transmission-remote-gtk
- warp
- twitter-color-emoji
- webfont-bundler
- whatsapp-emoji-font
- whatip
- wike
- wordbook
- lutris
- python313Packages.notobuilder
- lutris-free
- paperless-ngx
- yubioath-flutter

---

aurral
<pre>+ Received:
null

 ❯ .tests/discovery/mixes.test.ts:126:10
    124|   const radio = mixes.find((mix) =&gt; mix.id.startsWith(&quot;radio-&quot;))!;
    125|   const cover = await browse.getBrowseCover(testUser(userId), &quot;mix&quot;, r…
    126|   assert.deepEqual(cover, {
       |          ^
    127|     title: &quot;Boards Radio&quot;,
    128|     template: &quot;d1&quot;,

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/1]⎯

 Test Files  1 failed | 402 passed (403)
      Tests  1 failed | 2797 passed (2798)
   Start at  12:50:44
   Duration  396.13s (tests 69%, import 25%, transform 5%)

[ELIFECYCLE] Test failed. See above for more details.</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 837 warnings in 275.92s (0:04:35) =</pre>
