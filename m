From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inconsolata-lgc: 1.3 -> 2.200, modernize
Date: Sat, 23 May 2026 06:45:59 +0000
Message-ID: <523106.c4524459582@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106#issuecomment-4524459582
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523106`
Commit: [`fe4e29aef205505b4f38bd733a5b19833ad63af8`](https://github.com/NixOS/nixpkgs/commit/fe4e29aef205505b4f38bd733a5b19833ad63af8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe4e29aef205505b4f38bd733a5b19833ad63af8..pull/523106/head))
Merge: [`8814aeaf181b5a8c12a005deff97b09afc6edaf4`](https://github.com/NixOS/nixpkgs/commit/8814aeaf181b5a8c12a005deff97b09afc6edaf4)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/26326034121

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523106-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/hbfyy93kc50a47dym7z0pjg4l0pyjfxh-python3.13-fontforge-ref-sel-util-0.1.4 \
  /nix/store/5wzc0qdlidvfc9avb5liclc8rks41ax3-python3.13-fontforge-ref-sel-util-0.1.4-dist \
  /nix/store/rqlkd8w2d5a65bjn92a1xr3y5bir5rif-python3.14-fontforge-ref-sel-util-0.1.4 \
  /nix/store/kfn106wvv06aqbb099vi845d89bnjykc-python3.14-fontforge-ref-sel-util-0.1.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523106-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/6x9wagy7ffiv2c7j1xj2j9b9kmvy7n51-python3.13-fontforge-ref-sel-util-0.1.4 \
  /nix/store/jchabh09352pipdhch1sh401yraq0cy7-python3.13-fontforge-ref-sel-util-0.1.4-dist \
  /nix/store/lrs9h5lyfg6z8m2rzhnhmgv0bgfh6s9i-python3.14-fontforge-ref-sel-util-0.1.4 \
  /nix/store/3j0pp371kqr599gpmbva7j7gcpql2mkn-python3.14-fontforge-ref-sel-util-0.1.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523106-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/gbli52c2byb8xbirxcbq4nralwbl1swx-python3.13-fontforge-ref-sel-util-0.1.4 \
  /nix/store/qjgmfxl11dbzs94kdrkshx5d5j52sm2s-python3.13-fontforge-ref-sel-util-0.1.4-dist \
  /nix/store/5x3lq41przj6p44xkmda8pwwdaixq3f9-python3.14-fontforge-ref-sel-util-0.1.4 \
  /nix/store/6ish9hbsbc2zi575j7dr5jpm5hk94qmd-python3.14-fontforge-ref-sel-util-0.1.4-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- inconsolata-lgc

  :white_check_mark: 4 packages built:

- python313Packages.fontforge-ref-sel-util
- python313Packages.fontforge-ref-sel-util.dist
- python314Packages.fontforge-ref-sel-util
- python314Packages.fontforge-ref-sel-util.dist

---

Error logs: `x86_64-linux`

inconsolata-lgc
<pre>for i in Inconsolata-LGC-Bold.sfd; do ./makefont.py Inconsolata-LGC-Bold.otf $i; done
for i in Inconsolata-LGC-Italic.sfd; do ./makefont.py Inconsolata-LGC-Italic.otf $i; done
for i in Inconsolata-LGC-BoldItalic.sfd; do ./makefont.py Inconsolata-LGC-BoldItalic.otf $i; done
./makefont.py Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC.sfd
./regional.rb ro &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Romanian.sfd
./regional.rb pl &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Polish.sfd
./regional.rb bg &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Bulgarian.sfd
./regional.rb mkd &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Yugoslav.sfd
./regional.rb liv &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Livonian.sfd
./regional.rb smi &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Sami.sfd
./regional.rb zhp &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Pinyin.sfd
./regional.rb ewe &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-African.sfd
./regional.rb cv &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Chuvash.sfd
./regional.rb mah &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Marshallese.sfd
./regional.rb kbc &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Kadiweu.sfd
./regional.rb pedantic &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Pedantica.sfd
./makettc.py Inconsolata-LGC.raw.ttc Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC-Romanian.sfd Inconsolata-LGC-Polish.sfd Inconsolata-LGC-Bulgarian.sfd Inconsolata-LGC-Yugoslav.sfd Inconsolata-LGC-Livonian.sfd Inconsolata-LGC-Sami.sfd Inconsolata-LGC-Pinyin.sfd Inconsolata-LGC-African.sfd Inconsolata-LGC-Chuvash.sfd Inconsolata-LGC-Marshallese.sfd Inconsolata-LGC-Kadiweu.sfd Inconsolata-LGC-Pedantica.sfd
make: *** [Inconsolata-LGC.mk:39: Inconsolata-LGC.raw.ttc] Segmentation fault (core dumped)
make: *** Deleting file &#x27;Inconsolata-LGC.raw.ttc&#x27;
rm Inconsolata-LGC-Polish.sfd Inconsolata-LGC-BoldItalic-Hinted-raw.ttf Inconsolata-LGC-Marshallese.sfd Inconsolata-LGC-Hinted-raw.ttf Inconsolata-LGC-Bold-Hinted-raw.ttf Inconsolata-LGC-Romanian.sfd Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC-Bulgarian.sfd Inconsolata-LGC-Italic-Hinted-raw.ttf Inconsolata-LGC-Yugoslav.sfd Inconsolata-LGC-Pinyin.sfd Inconsolata-LGC-Kadiweu.sfd Inconsolata-LGC-African.sfd Inconsolata-LGC-Livonian.sfd Inconsolata-LGC-Chuvash.sfd Inconsolata-LGC-Sami.sfd Inconsolata-LGC-Pedantica.sfd</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- inconsolata-lgc

  :white_check_mark: 4 packages built:

- python313Packages.fontforge-ref-sel-util
- python313Packages.fontforge-ref-sel-util.dist
- python314Packages.fontforge-ref-sel-util
- python314Packages.fontforge-ref-sel-util.dist

---

Error logs: `aarch64-linux`

inconsolata-lgc
<pre>for i in Inconsolata-LGC-Bold.sfd; do ./makefont.py Inconsolata-LGC-Bold.otf $i; done
for i in Inconsolata-LGC-Italic.sfd; do ./makefont.py Inconsolata-LGC-Italic.otf $i; done
for i in Inconsolata-LGC-BoldItalic.sfd; do ./makefont.py Inconsolata-LGC-BoldItalic.otf $i; done
./makefont.py Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC.sfd
./regional.rb ro &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Romanian.sfd
./regional.rb pl &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Polish.sfd
./regional.rb bg &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Bulgarian.sfd
./regional.rb mkd &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Yugoslav.sfd
./regional.rb liv &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Livonian.sfd
./regional.rb smi &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Sami.sfd
./regional.rb zhp &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Pinyin.sfd
./regional.rb ewe &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-African.sfd
./regional.rb cv &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Chuvash.sfd
./regional.rb mah &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Marshallese.sfd
./regional.rb kbc &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Kadiweu.sfd
./regional.rb pedantic &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Pedantica.sfd
./makettc.py Inconsolata-LGC.raw.ttc Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC-Romanian.sfd Inconsolata-LGC-Polish.sfd Inconsolata-LGC-Bulgarian.sfd Inconsolata-LGC-Yugoslav.sfd Inconsolata-LGC-Livonian.sfd Inconsolata-LGC-Sami.sfd Inconsolata-LGC-Pinyin.sfd Inconsolata-LGC-African.sfd Inconsolata-LGC-Chuvash.sfd Inconsolata-LGC-Marshallese.sfd Inconsolata-LGC-Kadiweu.sfd Inconsolata-LGC-Pedantica.sfd
make: *** [Inconsolata-LGC.mk:39: Inconsolata-LGC.raw.ttc] Segmentation fault (core dumped)
make: *** Deleting file &#x27;Inconsolata-LGC.raw.ttc&#x27;
rm Inconsolata-LGC-Polish.sfd Inconsolata-LGC-BoldItalic-Hinted-raw.ttf Inconsolata-LGC-Marshallese.sfd Inconsolata-LGC-Hinted-raw.ttf Inconsolata-LGC-Bold-Hinted-raw.ttf Inconsolata-LGC-Romanian.sfd Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC-Bulgarian.sfd Inconsolata-LGC-Italic-Hinted-raw.ttf Inconsolata-LGC-Yugoslav.sfd Inconsolata-LGC-Pinyin.sfd Inconsolata-LGC-Kadiweu.sfd Inconsolata-LGC-African.sfd Inconsolata-LGC-Livonian.sfd Inconsolata-LGC-Chuvash.sfd Inconsolata-LGC-Sami.sfd Inconsolata-LGC-Pedantica.sfd</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- inconsolata-lgc

  :white_check_mark: 4 packages built:

- python313Packages.fontforge-ref-sel-util
- python313Packages.fontforge-ref-sel-util.dist
- python314Packages.fontforge-ref-sel-util
- python314Packages.fontforge-ref-sel-util.dist

---

Error logs: `aarch64-darwin`

inconsolata-lgc
<pre>for i in Inconsolata-LGC-Bold.sfd; do ./makefont.py Inconsolata-LGC-Bold.otf $i; done
for i in Inconsolata-LGC-Italic.sfd; do ./makefont.py Inconsolata-LGC-Italic.otf $i; done
for i in Inconsolata-LGC-BoldItalic.sfd; do ./makefont.py Inconsolata-LGC-BoldItalic.otf $i; done
./makefont.py Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC.sfd
./regional.rb ro &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Romanian.sfd
./regional.rb pl &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Polish.sfd
./regional.rb bg &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Bulgarian.sfd
./regional.rb mkd &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Yugoslav.sfd
./regional.rb liv &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Livonian.sfd
./regional.rb smi &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Sami.sfd
./regional.rb zhp &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Pinyin.sfd
./regional.rb ewe &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-African.sfd
./regional.rb cv &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Chuvash.sfd
./regional.rb mah &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Marshallese.sfd
./regional.rb kbc &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Kadiweu.sfd
./regional.rb pedantic &lt; Inconsolata-LGC-Intermediate.sfd &gt; Inconsolata-LGC-Pedantica.sfd
./makettc.py Inconsolata-LGC.raw.ttc Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC-Romanian.sfd Inconsolata-LGC-Polish.sfd Inconsolata-LGC-Bulgarian.sfd Inconsolata-LGC-Yugoslav.sfd Inconsolata-LGC-Livonian.sfd Inconsolata-LGC-Sami.sfd Inconsolata-LGC-Pinyin.sfd Inconsolata-LGC-African.sfd Inconsolata-LGC-Chuvash.sfd Inconsolata-LGC-Marshallese.sfd Inconsolata-LGC-Kadiweu.sfd Inconsolata-LGC-Pedantica.sfd
make: *** [Inconsolata-LGC.mk:39: Inconsolata-LGC.raw.ttc] Segmentation fault: 11
make: *** Deleting file &#x27;Inconsolata-LGC.raw.ttc&#x27;
rm Inconsolata-LGC-Polish.sfd Inconsolata-LGC-BoldItalic-Hinted-raw.ttf Inconsolata-LGC-Marshallese.sfd Inconsolata-LGC-Hinted-raw.ttf Inconsolata-LGC-Bold-Hinted-raw.ttf Inconsolata-LGC-Romanian.sfd Inconsolata-LGC-Intermediate.sfd Inconsolata-LGC-Bulgarian.sfd Inconsolata-LGC-Italic-Hinted-raw.ttf Inconsolata-LGC-Yugoslav.sfd Inconsolata-LGC-Pinyin.sfd Inconsolata-LGC-Kadiweu.sfd Inconsolata-LGC-African.sfd Inconsolata-LGC-Livonian.sfd Inconsolata-LGC-Chuvash.sfd Inconsolata-LGC-Sami.sfd Inconsolata-LGC-Pedantica.sfd</pre>
