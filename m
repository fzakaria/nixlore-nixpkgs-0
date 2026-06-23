From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fontpens: 0.3.0 -> 0.4.0
Date: Tue, 23 Jun 2026 19:57:12 +0000
Message-ID: <533118.c4782944212@nixpkgs.nixlore.dev>
In-Reply-To: <533118@nixpkgs.nixlore.dev>
References: <533118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533118#issuecomment-4782944212
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533118`
Commit: `deff7230186bd8b7253ae0f5b2b6860a5370cf5d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cantarell-fonts

  :white_check_mark: 60 packages built:

- fira-math
- fontbakery (python313Packages.fontbakery)
- jetbrains-mono
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- nanoemoji (python313Packages.nanoemoji)
- nomnatong
- noto-fonts-color-emoji
- nototools
- openmoji-black
- openmoji-color
- pixel-code
- python313Packages.afdko
- python313Packages.babelfont
- python313Packages.booleanoperations
- python313Packages.bumpfontversion
- python313Packages.cffsubr
- python313Packages.collidoscope
- python313Packages.diffenator2
- python313Packages.fontfeatures
- python313Packages.fontmake
- python313Packages.fontparts
- python313Packages.fontpens
- python313Packages.foundrytools
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.notobuilder
- shaperglot (python313Packages.shaperglot)
- python313Packages.statmake
- python313Packages.ufo-extractor
- python313Packages.ufo2ft
- python313Packages.ufomerge
- python313Packages.ufoprocessor
- python313Packages.vttlib
- python314Packages.afdko
- python314Packages.booleanoperations
- python314Packages.bumpfontversion
- python314Packages.cffsubr
- python314Packages.diffenator2
- python314Packages.fontmake
- python314Packages.fontparts
- python314Packages.fontpens
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.nanoemoji
- python314Packages.shaperglot
- python314Packages.ufo2ft
- python314Packages.ufoprocessor
- python314Packages.vttlib
- serenityos-emoji-font
- signal-desktop
- smc-chilanka
- smc-manjari
- twitter-color-emoji
- whatsapp-emoji-font

---

cantarell-fonts
<pre>[1/2] Merging translations for appstream/org.gnome.cantarell.metainfo.xml
[2/2] Generating src/cantarell-variable-font with a custom command
FAILED: [code=1] src/Cantarell-VF.otf
/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3 /build/source/scripts/make-variable-font.py ../src/Cantarell.designspace /nix/store/y4pqywggw68kcc9197rrxyksvghswa1n-python3.13-afdko-5.0.1/bin/otfautohint src/Cantarell-VF.otf
ERROR:
Traceback (most recent call last):
  File &quot;/build/source/scripts/make-variable-font.py&quot;, line 64, in &lt;module&gt;
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
    ...&lt;4 lines&gt;...
        ]
        ^
    )
    ^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/y4pqywggw68kcc9197rrxyksvghswa1n-python3.13-afdko-5.0.1/bin/otfautohint&#x27;, &#x27;--exclude-glyphs&#x27;, &#x27;uni0424&#x27;, &#x27;/build/source/build/src/Cantarell-VF.otf&#x27;]&#x27; returned non-zero exit status 1.
ninja: build stopped: subcommand failed.</pre>
