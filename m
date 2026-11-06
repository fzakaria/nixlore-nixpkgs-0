From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rolldown: 1.2.15 -> 1.2.16
Date: Fri, 06 Nov 2026 02:27:05 +0000
Message-ID: <583574.c6675205145@nixpkgs.nixlore.dev>
In-Reply-To: <583574@nixpkgs.nixlore.dev>
References: <583574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583574#issuecomment-6675205145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583574`
Commit: [`931c869b759b831612dd343f3223d4385057c79b`](https://github.com/NixOS/nixpkgs/commit/931c869b759b831612dd343f3223d4385057c79b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/931c869b759b831612dd343f3223d4385057c79b..pull/583574/head))
Merge: [`3ec0693ad3ee33536810eb0e7154552a36376c74`](https://github.com/NixOS/nixpkgs/commit/3ec0693ad3ee33536810eb0e7154552a36376c74)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145701271/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz46p6qf6pvzrwlxm8i0n8qy55s76zmw-rolldown-1.2.16 \
  /nix/store/zlddn4gc90q29mfqgf24df9ccnaz5b6i-openclaw-2026.10.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n9zc6pw0bn5rxm755l2dyfzif1a6d7wv-rolldown-1.2.16 \
  /nix/store/2wihyfc00y4mzsdi391bw63z3jb1clyb-openclaw-2026.10.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cbv5nizlrd74yyy0s81kqmmnq99l62v-openclaw-2026.10.5 \
  /nix/store/zxc8ylhnfwy1j4gw8x9zx1zaxccrchpz-rolldown-1.2.16
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rolldown
- openclaw

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rolldown
- openclaw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- openclaw
- rolldown
