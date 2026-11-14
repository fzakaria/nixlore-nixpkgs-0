From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pt2-clone: 1.93 -> 1.94
Date: Sat, 14 Nov 2026 08:24:49 +0000
Message-ID: <587869.c6874499233@nixpkgs.nixlore.dev>
In-Reply-To: <587869@nixpkgs.nixlore.dev>
References: <587869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587869#issuecomment-6874499233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587869`
Commit: [`02b03f8dfda4eb3a5679a1f1cdfe4cddf8964a3e`](https://github.com/NixOS/nixpkgs/commit/02b03f8dfda4eb3a5679a1f1cdfe4cddf8964a3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02b03f8dfda4eb3a5679a1f1cdfe4cddf8964a3e..pull/587869/head))
Merge: [`dc48e72f75680d6362cd5812a274fb72b140a1b8`](https://github.com/NixOS/nixpkgs/commit/dc48e72f75680d6362cd5812a274fb72b140a1b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43575297704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqjszig33zs2w2255g2vj2yda1lxc8hj-pt2-clone-1.94
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrw0vl2k1xzh4ixci75ljxj9zzc29mh4-pt2-clone-1.94
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xnpfdgk071l2c5ffy0kaisyvambv45k6-pt2-clone-1.94
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pt2-clone

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pt2-clone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pt2-clone
