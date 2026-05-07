From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Thu, 07 May 2026 03:41:31 +0000
Message-ID: <504978.c4394013191@nixpkgs.nixlore.dev>
In-Reply-To: <504978@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#issuecomment-4394013191
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504978`
Commit: `3a1d1f70cec35f3d774bc44d8a49a2dab174edf3`

---
### `x86_64-linux`

  :x: 27 packages failed to build:

- collabora-desktop
- collabora-online
- convertx
- gotenberg
- gotenberg.hyphen
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- material-icons
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist
- unoconv

  :white_check_mark: 150 packages built:

- alcarin-tengwar
- alcarin-tengwar.webfont
- alegreya-sans
- alegreya-sans.webfont
- aleo-fonts
- aleo-fonts.webfont
- apl2741-unicode
- apl386
- apl387
- apl387.webfont
- atkinson-hyperlegible-mono
- atkinson-hyperlegible-mono.webfont
- atkinson-hyperlegible-next
- atkinson-hyperlegible-next.webfont
- barlow
- barlow.webfont
- beedii
- beedii.webfont
- behdad-fonts
- behdad-fonts.webfont
- besley
- besley.webfont
- biz-ud-gothic
- blackout
- blackout.webfont
- bodoni-moda
- bodoni-moda.webfont
- borg-sans-mono
- brill
- bront_fonts
- cm_unicode
- cooper
- cooper-hewitt
- cooper.webfont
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
- hubot-sans.webfont
- ibm-plex
- ibm-plex.webfont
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
- ipaexfont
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
- linden-hill
- linden-hill.webfont
- linja-sike
- linux-libertine-g
- literata
- literata.webfont
- lora
- lora.webfont
- lxgw-fusionkai
- lxgw-wenkai
- lxgw-wenkai-tc
- medio
- melete
- merriweather
- merriweather-sans
- merriweather-sans.webfont
- merriweather.webfont
- meslo-lgs-nf
- minecraftia
- mona-sans
- mona-sans.webfont
- mph_2b_damase
- mpvScripts.modernx
- mpvScripts.modernx-zydezu
- mpvScripts.modernz
- mpvScripts.mpv-osc-modern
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
- route159
- route159.webfont
- rubik
- rubik.webfont
- sarasa-gothic
- satysfi
- scientifica
- seshat
- silicon
- smiley-sans
- smiley-sans.webfont
- sniglet
- sniglet.webfont
- stix-otf
- stix-two
- stix-two.webfont
- styluslabs-write
- sudo-font
- sudo-font.webfont
- takao
- times-newer-roman
- vegur
- wqy_microhei
- xits-math
- xkcd-font
- xkcd-font.webfont

---

Error logs: `x86_64-linux`

libreoffice-collabora
<pre>Defaults:
QEMU_LD_PREFIX  = /usr/gnemul/qemu-x86_64
QEMU_STACK_SIZE = 8388608 byte

You can use -E and -U options or the QEMU_SET_ENV and
QEMU_UNSET_ENV environment variables to set and unset
environment variables for the target process.
It is possible to provide several variables by separating them
by commas in getsubopt(3) style. Additionally it is possible to
provide the -E and -U options multiple times.
The following lines are equivalent:
    -E var1=val2 -E var2=val2 -U LD_PRELOAD -U LD_DEBUG
    -E var1=val2,var2=val2 -U LD_PRELOAD,LD_DEBUG
    QEMU_SET_ENV=var1=val2,var2=val2 QEMU_UNSET_ENV=LD_PRELOAD,LD_DEBUG
Note that if you provide several changes to a single variable
the last change will stay in effect.

See &lt;https://qemu.org/contribute/report-a-bug&gt; for how to report bugs.
More information on the QEMU project at &lt;https://qemu.org&gt;.
make: *** [Makefile:75: check-if-root] Error 1</pre>

libreoffice-fresh-unwrapped
<pre>Defaults:
QEMU_LD_PREFIX  = /usr/gnemul/qemu-x86_64
QEMU_STACK_SIZE = 8388608 byte

You can use -E and -U options or the QEMU_SET_ENV and
QEMU_UNSET_ENV environment variables to set and unset
environment variables for the target process.
It is possible to provide several variables by separating them
by commas in getsubopt(3) style. Additionally it is possible to
provide the -E and -U options multiple times.
The following lines are equivalent:
    -E var1=val2 -E var2=val2 -U LD_PRELOAD -U LD_DEBUG
    -E var1=val2,var2=val2 -U LD_PRELOAD,LD_DEBUG
    QEMU_SET_ENV=var1=val2,var2=val2 QEMU_UNSET_ENV=LD_PRELOAD,LD_DEBUG
Note that if you provide several changes to a single variable
the last change will stay in effect.

See &lt;https://qemu.org/contribute/report-a-bug&gt; for how to report bugs.
More information on the QEMU project at &lt;https://qemu.org&gt;.
make: *** [Makefile:72: check-if-root] Error 1</pre>

libreoffice-qt-unwrapped
<pre>&#x27;libreoffice-25.8.5.2/external/tarballs/a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip&#x27; -&gt; &#x27;/nix/store/bjafzc0knym6k4wlkkdkivvf84x1j6sy-xsltml_2.1.2.zip&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/xsltml_2.1.2.zip&#x27; -&gt; &#x27;/nix/store/bjafzc0knym6k4wlkkdkivvf84x1j6sy-xsltml_2.1.2.zip&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/38ef96b8dfe510d42707d9c781877914792541133e1870841463bfa73f883e32-zlib-1.3.1.tar.xz&#x27; -&gt; &#x27;/nix/store/ksb9dv3isnr2s8pb04j8rj8ffn1g27dw-zlib-1.3.1.tar.xz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/zlib-1.3.1.tar.xz&#x27; -&gt; &#x27;/nix/store/ksb9dv3isnr2s8pb04j8rj8ffn1g27dw-zlib-1.3.1.tar.xz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3-zstd-1.5.7.tar.gz&#x27; -&gt; &#x27;/nix/store/dw43fsi08b7ps8d86l7qx5iyr5wzjq7j-zstd-1.5.7.tar.gz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/zstd-1.5.7.tar.gz&#x27; -&gt; &#x27;/nix/store/dw43fsi08b7ps8d86l7qx5iyr5wzjq7j-zstd-1.5.7.tar.gz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22-libzmf-0.0.2.tar.xz&#x27; -&gt; &#x27;/nix/store/5dvdas7vca4gv1kyx3f8259f3qlmbpvz-libzmf-0.0.2.tar.xz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/libzmf-0.0.2.tar.xz&#x27; -&gt; &#x27;/nix/store/5dvdas7vca4gv1kyx3f8259f3qlmbpvz-libzmf-0.0.2.tar.xz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a-zxcvbn-c-2.6.tar.gz&#x27; -&gt; &#x27;/nix/store/2yzlpwv3wy0d1vqn5bdgxrn14ysj4f0v-zxcvbn-c-2.6.tar.gz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/zxcvbn-c-2.6.tar.gz&#x27; -&gt; &#x27;/nix/store/2yzlpwv3wy0d1vqn5bdgxrn14ysj4f0v-zxcvbn-c-2.6.tar.gz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba-zxing-cpp-2.3.0.tar.gz&#x27; -&gt; &#x27;/nix/store/cwy4sw581f031xvy4sqf4v39xqyx5pl1-zxing-cpp-2.3.0.tar.gz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/zxing-cpp-2.3.0.tar.gz&#x27; -&gt; &#x27;/nix/store/cwy4sw581f031xvy4sqf4v39xqyx5pl1-zxing-cpp-2.3.0.tar.gz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/libreoffice-help-25.8.5.2.tar.xz&#x27; -&gt; &#x27;/nix/store/1zm2qq01ydsmiq8sgi88qhjbqqy11vvv-libreoffice-help-25.8.5.2.tar.xz&#x27;
&#x27;libreoffice-25.8.5.2/external/tarballs/libreoffice-translations-25.8.5.2.tar.xz&#x27; -&gt; &#x27;/nix/store/7zxb24a8x43a4d41z4gc9apjm5ajd1rc-libreoffice-translations-25.8.5.2.tar.xz&#x27;
setting SOURCE_DATE_EPOCH to timestamp 1770935100 of file &quot;libreoffice-25.8.5.2/ChangeLog-translations&quot;
unpackPhase completed in 58 seconds
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/pcrdqdg8sxnfaiaaih048vnkywrr1glv-skip-broken-tests.patch
/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 1407: patch: command not found</pre>

material-icons
<pre>cp: cannot create directory &#x27;source/android/image/brightness_7&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/broken_image&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/brush&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/burst_mode&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/camera&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/camera_alt&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/camera_front&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/camera_rear&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/camera_roll&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/image/cases&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/maps&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/navigation&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/notification&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/places&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/social&#x27;: No space left on device
cp: cannot create directory &#x27;source/android/toggle&#x27;: No space left on device
cp: cannot create directory &#x27;source/font&#x27;: No space left on device
cp: cannot create directory &#x27;source/ios&#x27;: No space left on device
cp: cannot create directory &#x27;source/png&#x27;: No space left on device
do not know how to unpack source archive /nix/store/ix1r7ik2p4cfswqwydqip0p607d2a3rq-source</pre>
