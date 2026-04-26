From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installFonts: add `{include,exclude}Fonts`
Date: Sun, 26 Apr 2026 23:08:22 +0000
Message-ID: <513516.c4323265552@nixpkgs.nixlore.dev>
In-Reply-To: <513516@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516#issuecomment-4323265552
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513516`
Commit: [`081d37a8664d95089a82ee21940a7efd45d1eb39`](https://github.com/NixOS/nixpkgs/commit/081d37a8664d95089a82ee21940a7efd45d1eb39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/081d37a8664d95089a82ee21940a7efd45d1eb39..pull/513516/head))
Merge: [`8c9b11e166ccedbe9002abe6edeac14435724e20`](https://github.com/NixOS/nixpkgs/commit/8c9b11e166ccedbe9002abe6edeac14435724e20)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/24968962344

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ibm-plex
- ibm-plex.webfont

  :white_check_mark: 119 packages built:

- alcarin-tengwar
- aleo-fonts
- apl2741-unicode
- apl386
- apl387
- apl387.webfont
- atkinson-hyperlegible-mono
- atkinson-hyperlegible-next
- barlow
- barlow.webfont
- beedii
- behdad-fonts
- besley
- biz-ud-gothic
- blackout
- bodoni-moda
- borg-sans-mono
- bront_fonts
- cm_unicode
- cooper
- deckmaster
- dotcolon-fonts
- eb-garamond
- eb-garamond.webfont
- edukai
- eduli (moeli)
- edusong
- edwin
- fantasque-sans-mono
- fantasque-sans-mono.doc
- fantasque-sans-mono.webfont
- ferrum
- figtree
- figtree.webfont
- fira
- fira-code
- fira-code-symbols
- fira-go
- fira-go.webfont
- fira-math
- fira-mono
- fira-mono.webfont
- fira-sans
- fira-sans.webfont
- hack-font
- hannom
- hover
- hubot-sans
- installFonts
- ioskeley-mono.condensed
- ioskeley-mono.condensed-NF
- ioskeley-mono.condensed-unhinted
- ioskeley-mono.normal
- ioskeley-mono.normal-NF
- ioskeley-mono.normal-unhinted
- ioskeley-mono.semiCondensed
- ioskeley-mono.semiCondensed-NF
- ioskeley-mono.semiCondensed-unhinted
- ipamjfont
- jigmo
- jost
- komika-fonts
- komikahuna
- komikandy
- komikazba
- komikaze
- komikazoom
- league-of-moveable-type
- lora
- lxgw-fusionkai
- lxgw-wenkai
- lxgw-wenkai-tc
- material-icons
- medio
- melete
- merriweather
- merriweather-sans
- merriweather-sans.webfont
- merriweather.webfont
- meslo-lgs-nf
- minecraftia
- mona-sans
- mph_2b_damase
- mpvScripts.modernx
- mpvScripts.modernx-zydezu
- mpvScripts.modernz
- mpvScripts.mpv-osc-modern
- myrica
- nomnatong
- paratype-pt-mono
- paratype-pt-sans
- paratype-pt-serif
- penna
- roboto
- roboto-flex
- roboto-mono
- roboto-mono.webfont
- roboto-serif
- roboto-serif.webfont
- roboto-slab
- sarasa-gothic
- scientifica
- seshat
- silicon
- smiley-sans
- smiley-sans.webfont
- sniglet
- sniglet.webfont
- stix-otf
- stix-two
- styluslabs-write
- sudo-font
- takao
- times-newer-roman
- vegur
- wqy_microhei
- xits-math
- xkcd-font
- xkcd-font.webfont

---

Error logs: `x86_64-linux`

ibm-plex
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7p874cabc8as4b5qhapy9hjxsabylkin-ibm-plex-src
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ibm-plex
- ibm-plex.webfont

  :white_check_mark: 119 packages built:

- alcarin-tengwar
- aleo-fonts
- apl2741-unicode
- apl386
- apl387
- apl387.webfont
- atkinson-hyperlegible-mono
- atkinson-hyperlegible-next
- barlow
- barlow.webfont
- beedii
- behdad-fonts
- besley
- biz-ud-gothic
- blackout
- bodoni-moda
- borg-sans-mono
- bront_fonts
- cm_unicode
- cooper
- deckmaster
- dotcolon-fonts
- eb-garamond
- eb-garamond.webfont
- edukai
- eduli (moeli)
- edusong
- edwin
- fantasque-sans-mono
- fantasque-sans-mono.doc
- fantasque-sans-mono.webfont
- ferrum
- figtree
- figtree.webfont
- fira
- fira-code
- fira-code-symbols
- fira-go
- fira-go.webfont
- fira-math
- fira-mono
- fira-mono.webfont
- fira-sans
- fira-sans.webfont
- hack-font
- hannom
- hover
- hubot-sans
- installFonts
- ioskeley-mono.condensed
- ioskeley-mono.condensed-NF
- ioskeley-mono.condensed-unhinted
- ioskeley-mono.normal
- ioskeley-mono.normal-NF
- ioskeley-mono.normal-unhinted
- ioskeley-mono.semiCondensed
- ioskeley-mono.semiCondensed-NF
- ioskeley-mono.semiCondensed-unhinted
- ipamjfont
- jigmo
- jost
- komika-fonts
- komikahuna
- komikandy
- komikazba
- komikaze
- komikazoom
- league-of-moveable-type
- lora
- lxgw-fusionkai
- lxgw-wenkai
- lxgw-wenkai-tc
- material-icons
- medio
- melete
- merriweather
- merriweather-sans
- merriweather-sans.webfont
- merriweather.webfont
- meslo-lgs-nf
- minecraftia
- mona-sans
- mph_2b_damase
- mpvScripts.modernx
- mpvScripts.modernx-zydezu
- mpvScripts.modernz
- mpvScripts.mpv-osc-modern
- myrica
- nomnatong
- paratype-pt-mono
- paratype-pt-sans
- paratype-pt-serif
- penna
- roboto
- roboto-flex
- roboto-mono
- roboto-mono.webfont
- roboto-serif
- roboto-serif.webfont
- roboto-slab
- sarasa-gothic
- scientifica
- seshat
- silicon
- smiley-sans
- smiley-sans.webfont
- sniglet
- sniglet.webfont
- stix-otf
- stix-two
- styluslabs-write
- sudo-font
- takao
- times-newer-roman
- vegur
- wqy_microhei
- xits-math
- xkcd-font
- xkcd-font.webfont

---

Error logs: `aarch64-linux`

ibm-plex
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/64chi7bkhjxckn455gykd3mmw38xs7rn-ibm-plex-src
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ibm-plex
- ibm-plex.webfont

  :white_check_mark: 116 packages built:

- alcarin-tengwar
- aleo-fonts
- apl2741-unicode
- apl386
- apl387
- apl387.webfont
- atkinson-hyperlegible-mono
- atkinson-hyperlegible-next
- barlow
- barlow.webfont
- beedii
- behdad-fonts
- besley
- biz-ud-gothic
- blackout
- bodoni-moda
- borg-sans-mono
- bront_fonts
- cm_unicode
- cooper
- dotcolon-fonts
- eb-garamond
- eb-garamond.webfont
- edukai
- eduli (moeli)
- edusong
- edwin
- fantasque-sans-mono
- fantasque-sans-mono.doc
- fantasque-sans-mono.webfont
- ferrum
- figtree
- figtree.webfont
- fira
- fira-code
- fira-code-symbols
- fira-go
- fira-go.webfont
- fira-math
- fira-mono
- fira-mono.webfont
- fira-sans
- fira-sans.webfont
- hack-font
- hannom
- hubot-sans
- installFonts
- ioskeley-mono.condensed
- ioskeley-mono.condensed-NF
- ioskeley-mono.condensed-unhinted
- ioskeley-mono.normal
- ioskeley-mono.normal-NF
- ioskeley-mono.normal-unhinted
- ioskeley-mono.semiCondensed
- ioskeley-mono.semiCondensed-NF
- ioskeley-mono.semiCondensed-unhinted
- ipamjfont
- jigmo
- jost
- komika-fonts
- komikahuna
- komikandy
- komikazba
- komikaze
- komikazoom
- league-of-moveable-type
- lora
- lxgw-fusionkai
- lxgw-wenkai
- lxgw-wenkai-tc
- material-icons
- medio
- melete
- merriweather
- merriweather-sans
- merriweather-sans.webfont
- merriweather.webfont
- meslo-lgs-nf
- minecraftia
- mona-sans
- mph_2b_damase
- mpvScripts.modernx
- mpvScripts.modernx-zydezu
- mpvScripts.modernz
- mpvScripts.mpv-osc-modern
- myrica
- nomnatong
- paratype-pt-mono
- paratype-pt-sans
- paratype-pt-serif
- penna
- roboto
- roboto-flex
- roboto-mono
- roboto-mono.webfont
- roboto-serif
- roboto-serif.webfont
- roboto-slab
- sarasa-gothic
- scientifica
- seshat
- silicon
- smiley-sans
- smiley-sans.webfont
- sniglet
- sniglet.webfont
- stix-otf
- stix-two
- sudo-font
- takao
- times-newer-roman
- vegur
- wqy_microhei
- xits-math
- xkcd-font
- xkcd-font.webfont

---

Error logs: `x86_64-darwin`

ibm-plex
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/c3mns5gbhpd4s1maibhg273dwjr0zcwv-ibm-plex-src
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
fixupPhase completed in 36 seconds</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ibm-plex
- ibm-plex.webfont

  :white_check_mark: 116 packages built:

- alcarin-tengwar
- aleo-fonts
- apl2741-unicode
- apl386
- apl387
- apl387.webfont
- atkinson-hyperlegible-mono
- atkinson-hyperlegible-next
- barlow
- barlow.webfont
- beedii
- behdad-fonts
- besley
- biz-ud-gothic
- blackout
- bodoni-moda
- borg-sans-mono
- bront_fonts
- cm_unicode
- cooper
- dotcolon-fonts
- eb-garamond
- eb-garamond.webfont
- edukai
- eduli (moeli)
- edusong
- edwin
- fantasque-sans-mono
- fantasque-sans-mono.doc
- fantasque-sans-mono.webfont
- ferrum
- figtree
- figtree.webfont
- fira
- fira-code
- fira-code-symbols
- fira-go
- fira-go.webfont
- fira-math
- fira-mono
- fira-mono.webfont
- fira-sans
- fira-sans.webfont
- hack-font
- hannom
- hubot-sans
- installFonts
- ioskeley-mono.condensed
- ioskeley-mono.condensed-NF
- ioskeley-mono.condensed-unhinted
- ioskeley-mono.normal
- ioskeley-mono.normal-NF
- ioskeley-mono.normal-unhinted
- ioskeley-mono.semiCondensed
- ioskeley-mono.semiCondensed-NF
- ioskeley-mono.semiCondensed-unhinted
- ipamjfont
- jigmo
- jost
- komika-fonts
- komikahuna
- komikandy
- komikazba
- komikaze
- komikazoom
- league-of-moveable-type
- lora
- lxgw-fusionkai
- lxgw-wenkai
- lxgw-wenkai-tc
- material-icons
- medio
- melete
- merriweather
- merriweather-sans
- merriweather-sans.webfont
- merriweather.webfont
- meslo-lgs-nf
- minecraftia
- mona-sans
- mph_2b_damase
- mpvScripts.modernx
- mpvScripts.modernx-zydezu
- mpvScripts.modernz
- mpvScripts.mpv-osc-modern
- myrica
- nomnatong
- paratype-pt-mono
- paratype-pt-sans
- paratype-pt-serif
- penna
- roboto
- roboto-flex
- roboto-mono
- roboto-mono.webfont
- roboto-serif
- roboto-serif.webfont
- roboto-slab
- sarasa-gothic
- scientifica
- seshat
- silicon
- smiley-sans
- smiley-sans.webfont
- sniglet
- sniglet.webfont
- stix-otf
- stix-two
- sudo-font
- takao
- times-newer-roman
- vegur
- wqy_microhei
- xits-math
- xkcd-font
- xkcd-font.webfont

---

Error logs: `aarch64-darwin`

ibm-plex
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p3w6fzaz57wwshi0d58x1xfgd9549x3x-ibm-plex-src
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }</pre>
