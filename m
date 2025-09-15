From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] espeak-ng: 1.51.1 -> 1.52.0; piper-tts: 2023.11.14-2 -> 1.3.0; piper-train: drop
Date: Mon, 15 Sep 2025 16:36:38 +0000
Message-ID: <439761.c3293031390@nixpkgs.nixlore.dev>
In-Reply-To: <439761@nixpkgs.nixlore.dev>
References: <439761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439761#issuecomment-3293031390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439761`
Commit: `25dcf1ac1ceb7082f45ebb0f14f7119b2ad9d35e`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- calibre
- unbook

  :white_check_mark: 52 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- chickenPackages_5.chickenEggs.espeak
- durden-wrapped
- ekho
- emacspeak
- espeak (espeak-ng)
- espeakup
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- jogger
- klavaro
- mob
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- piper-phonemize
- piper-tts
- piper-tts.dist
- pipeworld-wrapped
- prio-wrapped
- python312Packages.espeak-phonemizer
- python312Packages.espeak-phonemizer.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.misaki
- python312Packages.misaki.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.espeak-phonemizer
- python313Packages.espeak-phonemizer.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- speechd
- wordbook
- xarcan

---

Error logs: `x86_64-linux`

calibre
<pre>Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/mh2rq1j81h9brj0f04f0blngds0sn4bg-calibre-8.7.0.tar.xz
source root is calibre-8.7.0
setting SOURCE_DATE_EPOCH to timestamp 1752810077 of file &quot;calibre-8.7.0/update-on-ox&quot;
Running phase: patchPhase
applying patch /nix/store/f8s3hfx2g9vp1b00gvix1ra4wxsldr98-0001-only-plugin-update.patch
patching file src/calibre/gui2/update.py
applying patch /nix/store/pw6ahmbigy2n0p0y0a7faswy2bv9g20y-0007-Hardening-Qt-code.patch
patching file setup/build.py
Hunk #2 succeeded at 735 (offset 1 line).
applying patch /nix/store/myrf47p5l5hmwphi1x61g3555bj8806v-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 100 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j12
ninja: error: loading &#x27;build.ninja&#x27;: No such file or directory</pre>
