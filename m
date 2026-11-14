From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2tv: 2.8.0 -> 2.9.0
Date: Sat, 14 Nov 2026 22:38:23 +0000
Message-ID: <588339.c6885306139@nixpkgs.nixlore.dev>
In-Reply-To: <588339@nixpkgs.nixlore.dev>
References: <588339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588339#issuecomment-6885306139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588339`
Commit: [`3e8c86f1b160324e68eb4f32e8032b081c2a6d4d`](https://github.com/NixOS/nixpkgs/commit/3e8c86f1b160324e68eb4f32e8032b081c2a6d4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e8c86f1b160324e68eb4f32e8032b081c2a6d4d..pull/588339/head))
Merge: [`bf6b3e1544f1ad4a259b0ee544902697a7f5e6ed`](https://github.com/NixOS/nixpkgs/commit/bf6b3e1544f1ad4a259b0ee544902697a7f5e6ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43647996399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqn55zks2bzsv33pcca8dlyi3v4rka89-go2tv-lite-2.9.0 \
  /nix/store/75wd39q3ckl6mxwapn9zbrcbj7hc3nfp-go2tv-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96dfy8ghmq2453hydq64pmf0g3vajgcs-go2tv-2.9.0 \
  /nix/store/mm8w7bipd352a3gj05z3isdiqsm1qk6w-go2tv-lite-2.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go2tv
- go2tv-lite

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- go2tv
- go2tv-lite
