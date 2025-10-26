From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] owntone: 28.12 -> 29.0
Date: Sun, 26 Oct 2025 12:53:39 +0000
Message-ID: <455183.c3448493216@nixpkgs.nixlore.dev>
In-Reply-To: <455183@nixpkgs.nixlore.dev>
References: <455183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455183#issuecomment-3448493216
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455183`
Commit: `5b681bb25b2b73fc354cb9deab36fc61069ad4dc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- owntone

---
### `aarch64-linux`

  :x: 1 package failed to build:

- owntone

---

Error logs: `x86_64-linux`

owntone
<pre>copying path '/nix/store/zmdy9zqvw4qlgcnii5l33s4nwhcrhyng-sdl3-3.2.20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bdnbmvvqsl7jw8kgnsgnf7scrxi42mis-sdl2-compat-2.32.56' from 'https://cache.nixos.org'...
copying path '/nix/store/mp5l7cvjmch8f8fhv2h7bvbc64rfsg03-ffmpeg-7.1.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0h3gim7waip1rhnl03vzii650mkp3nna-ffmpeg-7.1.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p1qgqmybzsra4xm6wl12ml1d2hi7vs90-ffmpeg-7.1.1-dev' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/1sb9pkciq1bldg3r67h3ys4mkc68d26b-source
source root is source
Running phase: patchPhase
applying patch /nix/store/cb07mqq3a5b5chbwfjjxx6qcbv8gmi7z-gettext-0.25.patch
patching file configure.ac
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
autopoint: *** The AM_GNU_GETTEXT_VERSION declaration in your configure.ac
               file requires the infrastructure from gettext-0.25 but this version
               is older. Please upgrade to gettext-0.25 or newer.
autopoint: *** Stop.
autoreconf: error: autopoint failed with exit status: 1</pre>

---

Error logs: `aarch64-linux`

owntone
<pre>copying path '/nix/store/660rxi2p1dws5ady3yab4a84rjhd9q16-sdl3-3.2.20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5jvwfglpnndarii8zck5my82xv57glir-sdl2-compat-2.32.56' from 'https://cache.nixos.org'...
copying path '/nix/store/160400kgdnq89x6qz9cgnsz3g1vpfnrk-ffmpeg-7.1.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/kl8rnnidq69jihih96x5ix7v6qj5sn1j-ffmpeg-7.1.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/34za6ai6hnzzxpcl1aiwlirrh28ac915-ffmpeg-7.1.1-dev' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/1sb9pkciq1bldg3r67h3ys4mkc68d26b-source
source root is source
Running phase: patchPhase
applying patch /nix/store/cb07mqq3a5b5chbwfjjxx6qcbv8gmi7z-gettext-0.25.patch
patching file configure.ac
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
autopoint: *** The AM_GNU_GETTEXT_VERSION declaration in your configure.ac
               file requires the infrastructure from gettext-0.25 but this version
               is older. Please upgrade to gettext-0.25 or newer.
autopoint: *** Stop.
autoreconf: error: autopoint failed with exit status: 1</pre>
