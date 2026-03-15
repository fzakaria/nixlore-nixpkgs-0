From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zensical: 0.0.24 -> 0.0.27
Date: Sun, 15 Mar 2026 07:36:01 +0000
Message-ID: <500006.c4062476478@nixpkgs.nixlore.dev>
In-Reply-To: <500006@nixpkgs.nixlore.dev>
References: <500006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500006#issuecomment-4062476478
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500006`
Commit: [`5e1070761e80f88b7e601f8813c6cc89f15c788b`](https://github.com/NixOS/nixpkgs/commit/5e1070761e80f88b7e601f8813c6cc89f15c788b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e1070761e80f88b7e601f8813c6cc89f15c788b..pull/500006/head))
Merge: [`87709ae9377d27694a7637a18ef88b5927288738`](https://github.com/NixOS/nixpkgs/commit/87709ae9377d27694a7637a18ef88b5927288738)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23105484811

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500006-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqlqrsimc1d1dgp4hvvrq7ygjsnxvl4h-zensical-0.0.27 \
  /nix/store/850hkq423kafj8nqrzpfsrhalxqs0abs-zensical-0.0.27-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500006-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hfx9nd9nvwy51q20a3f35cq5idz1lxdb-zensical-0.0.27 \
  /nix/store/cs5nk8g2x8faxgzcxy436gj2jczch9sh-zensical-0.0.27-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500006-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hb6y8grwxrkr3a626f2734iik465akxq-zensical-0.0.27 \
  /nix/store/fn288d30hc0p9znzk08z0l9q94baapac-zensical-0.0.27-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500006-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndkf3rslsxhh5qy1x42xh7n25yp6b82q-zensical-0.0.27 \
  /nix/store/sq2i8yl5vfkgwvgv5m5kwfjqbzgns4m9-zensical-0.0.27-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zensical
- zensical.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zensical
- zensical.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- zensical
- zensical.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- zensical
- zensical.dist
