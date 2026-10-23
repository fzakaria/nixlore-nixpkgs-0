From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfs4: 0.8.1 -> 0.9.0
Date: Fri, 23 Oct 2026 13:58:17 +0000
Message-ID: <577546.c6366604310@nixpkgs.nixlore.dev>
In-Reply-To: <577546@nixpkgs.nixlore.dev>
References: <577546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577546#issuecomment-6366604310
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 577546 --tests`
Commit: [`573ebd9ce795c4b7b8ddd79858e238109ed8f03f`](https://github.com/NixOS/nixpkgs/commit/573ebd9ce795c4b7b8ddd79858e238109ed8f03f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/573ebd9ce795c4b7b8ddd79858e238109ed8f03f..pull/577546/head))
Merge: [`cec1f79ece33c76ba12ba74b4a6c8439ad77d4bc`](https://github.com/NixOS/nixpkgs/commit/cec1f79ece33c76ba12ba74b4a6c8439ad77d4bc)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39962660405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pl89akhp543p6sq90l2wh477jjk8caxp-z-library-desktop-3.2.1 \
  /nix/store/vb55vk9zgwgdy8fpf3lia47j28344x4w-onionshare-2.6.5-dist \
  /nix/store/gbfkwpyyhk97x68v8wd9fkrjd0vic0gj-ivpn-ui-3.16.1 \
  /nix/store/a2gfswz75qv5l9dp2sz0s2dp0qyrx5x9-tractor-5.1.0-dist \
  /nix/store/zxf6zfcgmlmcij8l9qynhk70kns1ycwk-onionshare-cli-2.6.5-dist \
  /nix/store/7szdjphha4akmvfzncvrnakx5qf6vlab-onionshare-2.6.5 \
  /nix/store/7gpy5820n39lqwfngncx0ncgr4ccm440-ivpn-service-3.16.1 \
  /nix/store/x09wbx77njfjqznw6zhxkvsid91nwal7-carburetor-5.1.1 \
  /nix/store/ciljgsapvpc6lpaf91bfh9cdf3xik9mp-onionshare-cli-2.6.5 \
  /nix/store/c9g8bmcgnrbdr738malf1c4hbr2v73gj-obfs4-0.9.0 \
  /nix/store/g1kgr4d66axg37bhhhr79c2aaphrq0gi-tractor-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vjb4axlsx0vn25a6margsdzn4r0k7726-onionshare-2.6.5-dist \
  /nix/store/1fdffslnmxvvnznqfic9aqq2p5wy3s9j-onionshare-cli-2.6.5-dist \
  /nix/store/7l4aylrig72lzs5qbc2wdj4m231mx9yk-obfs4-0.9.0 \
  /nix/store/2zdhy0fg2gr5gw7wrdvk1k5jlzafgrp9-ivpn-service-3.16.1 \
  /nix/store/kqmpw6p1yh179x6804yw5rsy0kfm8ip3-onionshare-2.6.5 \
  /nix/store/m8gkln0yq5hddlzar1sgkypxfmmwrym9-tractor-5.1.0 \
  /nix/store/dmisp7fvx9n1v3vxr5wca8x2rdlk38pn-carburetor-5.1.1 \
  /nix/store/1w4r8s50xd0a50jh757fnyiz9shh52dk-onionshare-cli-2.6.5 \
  /nix/store/xqyk03rbm5xxhd0bydyp6r3g1plrb0mp-z-library-desktop-3.2.1 \
  /nix/store/zwbwbailb7sr4g7lpyldp0b9fq45qiwg-tractor-5.1.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- ivpn-service
- obfs4
- onionshare
- carburetor
- ivpn-ui
- tractor
- z-library-desktop
- onionshare-gui (onionshare.tests.onionshare-gui)

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- obfs4
- ivpn-service
- onionshare
- onionshare-gui (onionshare.tests.onionshare-gui)
- tractor
- carburetor
- z-library-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- onionshare.tests.onionshare-gui
:x: 1 package failed to build:

- obfs4
:x: 1 package still failing to build (also failed on master):

- onionshare
