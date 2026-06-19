From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fontpens: 0.3.0 -> 0.4.0
Date: Fri, 19 Jun 2026 06:01:48 +0000
Message-ID: <533118.c4748917850@nixpkgs.nixlore.dev>
In-Reply-To: <533118@nixpkgs.nixlore.dev>
References: <533118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533118#issuecomment-4748917850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533118`
Commit: `bcee192ea5260509d3ca398fdc84ef64dc31354b`

---
### `x86_64-linux`

  :x: 57 packages failed to build:

- cantarell-fonts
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
- python313Packages.bumpfontversion
- python313Packages.cffsubr
- python313Packages.collidoscope
- python313Packages.diffenator2
- python313Packages.fontfeatures
- python313Packages.fontmake
- python313Packages.fontparts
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
- python314Packages.bumpfontversion
- python314Packages.cffsubr
- python314Packages.diffenator2
- python314Packages.fontmake
- python314Packages.fontparts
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

  :white_check_mark: 4 packages built:

- python313Packages.booleanoperations
- python313Packages.fontpens
- python314Packages.booleanoperations
- python314Packages.fontpens

---

python313Packages.fontparts
<pre>
+  ((0, 0), &#x27;line&#x27;, False, &#x27;point 0&#x27;),
-  ((0.0, 200.0), &#x27;line&#x27;, False, &#x27;point 1&#x27;),
?     --     --

+  ((0, 200), &#x27;line&#x27;, False, &#x27;point 1&#x27;),
-  ((200.0, 200.0), &#x27;line&#x27;, False, &#x27;point 2&#x27;),
?       --     --

+  ((200, 200), &#x27;line&#x27;, False, &#x27;point 2&#x27;),
-  ((200.0, 0.0), &#x27;line&#x27;, False, &#x27;point 3&#x27;),
?       --  --

+  ((200, 0), &#x27;line&#x27;, False, &#x27;point 3&#x27;),
   &#x27;endPath&#x27;)

----------------------------------------------------------------------
Ran 1624 tests in 1.247s

FAILED (failures=2, skipped=1)</pre>

python314Packages.fontparts
<pre>
+  ((0, 0), &#x27;line&#x27;, False, &#x27;point 0&#x27;),
-  ((0.0, 200.0), &#x27;line&#x27;, False, &#x27;point 1&#x27;),
?     --     --

+  ((0, 200), &#x27;line&#x27;, False, &#x27;point 1&#x27;),
-  ((200.0, 200.0), &#x27;line&#x27;, False, &#x27;point 2&#x27;),
?       --     --

+  ((200, 200), &#x27;line&#x27;, False, &#x27;point 2&#x27;),
-  ((200.0, 0.0), &#x27;line&#x27;, False, &#x27;point 3&#x27;),
?       --  --

+  ((200, 0), &#x27;line&#x27;, False, &#x27;point 3&#x27;),
   &#x27;endPath&#x27;)

----------------------------------------------------------------------
Ran 1624 tests in 0.895s

FAILED (failures=2, skipped=1)</pre>
