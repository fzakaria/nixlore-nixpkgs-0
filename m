From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consumo: init at 0.13.0
Date: Fri, 27 Mar 2026 22:20:44 +0000
Message-ID: <501618.c4145668952@nixpkgs.nixlore.dev>
In-Reply-To: <501618@nixpkgs.nixlore.dev>
References: <501618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501618#issuecomment-4145668952
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501618`
Commit: [`2b8e60b849214d9bd2d6264419eec120dd791752`](https://github.com/NixOS/nixpkgs/commit/2b8e60b849214d9bd2d6264419eec120dd791752) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b8e60b849214d9bd2d6264419eec120dd791752..pull/501618/head))
Merge: [`7981294b99da060349c8e5ffaa569333b2a0f7b0`](https://github.com/NixOS/nixpkgs/commit/7981294b99da060349c8e5ffaa569333b2a0f7b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23669519829

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501618-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/417ycymq7p29lp9x438fmvprng7ccgz9-consumo-0.5.0 \
  /nix/store/mqd30cz33isshqmix9012kad0rbrbf08-consumo-0.5.0-dist \
  /nix/store/yjxcvwg7mplnzlws47v6aisbmkw0b2an-consumo-0.5.0 \
  /nix/store/kknkq02k6yn58wci5wbmaz9ssm62srhk-consumo-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501618-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3g34d1gd6ciz092zfj7lxcvp7x5nwgq0-consumo-0.5.0 \
  /nix/store/6iff7wz5vbfggh09yzlpgc41rls6qzx7-consumo-0.5.0-dist \
  /nix/store/i5y3abjyz39dyw9k2h3gpvcnddvnr4lc-consumo-0.5.0 \
  /nix/store/q3w8w08vfn68rnhgczb3charrpklv3xf-consumo-0.5.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501618-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvj6g50d9b6cq05saw37hvaxwnqpzg8q-consumo-0.5.0 \
  /nix/store/dkz1lahiacx30abvdjiz2psp4y0zljlf-consumo-0.5.0-dist \
  /nix/store/06pjcb7bvzwwp54a5zqngyqsmh5r4rai-consumo-0.5.0 \
  /nix/store/zapczswvfnf5yynfsx92a8snr450ny6b-consumo-0.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501618-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibknkm6wg6cgr4yj5pp0mlm8s2pvd454-consumo-0.5.0 \
  /nix/store/jsdknmc51jzsyq7ikcllgxfrrwv0f2pq-consumo-0.5.0-dist \
  /nix/store/aa656xx95xkjdv8932a20pfl93islzm6-consumo-0.5.0 \
  /nix/store/yw4w941fwjf2rnzl8pwx8dn63bvzcvgw-consumo-0.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- consumo (python313Packages.consumo)
- consumo.dist (python313Packages.consumo.dist)
- python314Packages.consumo
- python314Packages.consumo.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- consumo (python313Packages.consumo)
- consumo.dist (python313Packages.consumo.dist)
- python314Packages.consumo
- python314Packages.consumo.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- consumo (python313Packages.consumo)
- consumo.dist (python313Packages.consumo.dist)
- python314Packages.consumo
- python314Packages.consumo.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- consumo (python313Packages.consumo)
- consumo.dist (python313Packages.consumo.dist)
- python314Packages.consumo
- python314Packages.consumo.dist
