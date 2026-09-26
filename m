From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-vhdl: 1.5.0-unstable-2026-08-10 -> 2.0.3-unstable-2026-09-14
Date: Sat, 26 Sep 2026 12:05:06 +0000
Message-ID: <556898.c5846118115@nixpkgs.nixlore.dev>
In-Reply-To: <556898@nixpkgs.nixlore.dev>
References: <556898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556898#issuecomment-5846118115
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 556898`
Commit: [`a7edaa622eaeb45c7bd7aeb4514943787822cbdf`](https://github.com/NixOS/nixpkgs/commit/a7edaa622eaeb45c7bd7aeb4514943787822cbdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7edaa622eaeb45c7bd7aeb4514943787822cbdf..pull/556898/head))
Merge: [`0a5c8fbf9b6ea6d5874e65d36895db098e9ecf2e`](https://github.com/NixOS/nixpkgs/commit/0a5c8fbf9b6ea6d5874e65d36895db098e9ecf2e)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36240211515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/4qpa5fp88zdc7xawk149d4s4rb9qvqq8-python3.13-tree-sitter-vhdl-2.0.3+unstable20260914-dist \
  /nix/store/hfwrigayvfdd4yfh6x1wk2lnfh32njyv-evil-helix-20250915 \
  /nix/store/mgakkyr37jdrppch59s69x9gjw59zca4-tree-sitter-vhdl-2.0.3-unstable-2026-09-14 \
  /nix/store/6a6s3ki504mg31wpm7xhdm7dzncgwd10-helix-25.07.1 \
  /nix/store/khi5szkcwvcl1mx06j1sg7sk9fcska7l-python3.13-tree-sitter-vhdl-2.0.3+unstable20260914 \
  /nix/store/ka3x4b4f0jv88f0yjk66ic05fg60kmjs-python3.14-tree-sitter-vhdl-2.0.3+unstable20260914-dist \
  /nix/store/idkflif41a72rj7r6fvgs5a22kvfgh8f-python3.14-tree-sitter-vhdl-2.0.3+unstable20260914 \
  /nix/store/98r988sb1sh2djl2bzysqg5np37jgs9v-steelix-0-unstable-2026-05-21 \
  /nix/store/11fswws3j2vcrqgaq409iskkyjbmgwa1-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/gn19rgs1dn96ilzk5d845pxk3v5w265h-tree-sitter-vhdl-2.0.3-unstable-2026-09-14 \
  /nix/store/0wq4pb2mn605x4wrh7ccwygrnljvvvz2-python3.13-tree-sitter-vhdl-2.0.3+unstable20260914-dist \
  /nix/store/idcy9r3qbrz42s2yv3nwhyvpg5470aq7-steelix-0-unstable-2026-05-21 \
  /nix/store/fnynwqn51hh7ln1npf81ydn28bb1kdqz-python3.14-tree-sitter-vhdl-2.0.3+unstable20260914-dist \
  /nix/store/6pqvnk92jbsg22kbl8khkhiapdb5rman-diffsitter-0.8.4 \
  /nix/store/4bbbd6xd479b017g06p8ybk4y4zw22pj-python3.13-tree-sitter-vhdl-2.0.3+unstable20260914 \
  /nix/store/dvd2pkhm4qrzg1wid1yk75chdqjgrxs9-evil-helix-20250915 \
  /nix/store/j5ygdxc7w1mc94day55njq8cm8n9glzv-python3.14-tree-sitter-vhdl-2.0.3+unstable20260914 \
  /nix/store/y0xv42ngzq86lblw86qz9aj7mmclkn32-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/g87xkgy4zlvnkzigra66lr5sr5qiy4q4-python3.13-tree-sitter-vhdl-2.0.3+unstable20260914-dist \
  /nix/store/1994i8yw5a560lbn83bp2ndiiqy5c8x8-helix-25.07.1 \
  /nix/store/0hlm1cxid8gag988vz4yffbdf82m3b4g-steelix-0-unstable-2026-05-21 \
  /nix/store/lyki0pfdvw5ijqp3dpz034i3y1kwgm0x-evil-helix-20250915 \
  /nix/store/zln6j11q0sc69sm7aid3v1zf4lqgpsac-diffsitter-0.8.4 \
  /nix/store/zg9my0680xqn4h7ang6ccwxpqm6yzawc-python3.14-tree-sitter-vhdl-2.0.3+unstable20260914-dist \
  /nix/store/18iwac72rbkdb60lgna12yf41h66g0sz-python3.14-tree-sitter-vhdl-2.0.3+unstable20260914 \
  /nix/store/dzlf0c111hy4bfd0sx3fjx0zw6kw1q3d-python3.13-tree-sitter-vhdl-2.0.3+unstable20260914 \
  /nix/store/83msm3jq2a8m3pmm78gkfi3bcfg1bvv8-tree-sitter-vhdl-2.0.3-unstable-2026-09-14
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- steelix
- tree-sitter-grammars.tree-sitter-vhdl
