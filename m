From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule-gui: fix build with cmake4
Date: Sun, 19 Oct 2025 05:26:02 +0000
Message-ID: <453039.c3419228651@nixpkgs.nixlore.dev>
In-Reply-To: <453039@nixpkgs.nixlore.dev>
References: <453039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453039#issuecomment-3419228651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453039`
Commit: [`000b7bd881b3387c412d549d2f389f483a6b560e`](https://github.com/NixOS/nixpkgs/commit/000b7bd881b3387c412d549d2f389f483a6b560e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/000b7bd881b3387c412d549d2f389f483a6b560e..pull/453039/head))
Merge: [`7df605fc4300093d3bf35acb90ab81fc578b5222`](https://github.com/NixOS/nixpkgs/commit/7df605fc4300093d3bf35acb90ab81fc578b5222)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18625826961

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453039-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1m7i4c31l9zgkn55a4m8hd46kndbnb8-amule-daemon-2.3.3 \
  /nix/store/b16n730vbzqpfj54jh749j2lmmwhvj8w-amule-gui-2.3.3 \
  /nix/store/hmqd3q9lmjj2b964i4c91bnf74x8lnzh-amule-web-2.3.3 \
  /nix/store/n1r6qhl9c9a887d2c5q1lhjmngyv7g3g-amule-2.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453039-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xn8qm6l0al42xranks49ksxmmlz058l5-amule-2.3.3 \
  /nix/store/66pp9hichspxri1yiaibqyshqk8w8l5r-amule-daemon-2.3.3 \
  /nix/store/cyg91mwgpqlynr3dhhpla0wwz5vd3wmv-amule-gui-2.3.3 \
  /nix/store/wa3nxmdb7980avcp58b6anwq08hrgxy2-amule-web-2.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
