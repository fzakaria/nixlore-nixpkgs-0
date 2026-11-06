From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilite: 3.6.4 -> 3.6.6
Date: Fri, 06 Nov 2026 03:10:43 +0000
Message-ID: <583117.c6675820163@nixpkgs.nixlore.dev>
In-Reply-To: <583117@nixpkgs.nixlore.dev>
References: <583117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583117#issuecomment-6675820163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583117`
Commit: [`0c4a1bd92f1ecc8d697986616497e475d6bf0c6c`](https://github.com/NixOS/nixpkgs/commit/0c4a1bd92f1ecc8d697986616497e475d6bf0c6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c4a1bd92f1ecc8d697986616497e475d6bf0c6c..pull/583117/head))
Merge: [`3ffa67b17116f86d44a2d546c36342ed10ce42e4`](https://github.com/NixOS/nixpkgs/commit/3ffa67b17116f86d44a2d546c36342ed10ce42e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154443005/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6pwjkkbssq80zpxv7izbwjb1h2bmwrj-prometheus-3.6.6 \
  /nix/store/h49lp3n7aq0z3rcpykv2ay4nm1kvw55m-Reposilite-3.6.6 \
  /nix/store/h9yif7f35k1fpg8x02ys28zlv2vf1hxh-migration-3.6.6 \
  /nix/store/ba8mywaabdkh9pmksqq6zyzyc1g2nwl5-groovy-3.6.6 \
  /nix/store/zjs31hisbg48f8fi70dgrifmax0s8085-checksum-3.6.6 \
  /nix/store/d786gmnf58ksch7vdll7gpj4djfkm4y3-swagger-3.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjs31hisbg48f8fi70dgrifmax0s8085-checksum-3.6.6 \
  /nix/store/v6pwjkkbssq80zpxv7izbwjb1h2bmwrj-prometheus-3.6.6 \
  /nix/store/ba8mywaabdkh9pmksqq6zyzyc1g2nwl5-groovy-3.6.6 \
  /nix/store/vm9ygffqvcdlvqfx4ch7xjwy1v9p5f65-Reposilite-3.6.6 \
  /nix/store/h9yif7f35k1fpg8x02ys28zlv2vf1hxh-migration-3.6.6 \
  /nix/store/d786gmnf58ksch7vdll7gpj4djfkm4y3-swagger-3.6.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjs31hisbg48f8fi70dgrifmax0s8085-checksum-3.6.6 \
  /nix/store/ba8mywaabdkh9pmksqq6zyzyc1g2nwl5-groovy-3.6.6 \
  /nix/store/v6pwjkkbssq80zpxv7izbwjb1h2bmwrj-prometheus-3.6.6 \
  /nix/store/h9yif7f35k1fpg8x02ys28zlv2vf1hxh-migration-3.6.6 \
  /nix/store/wm3dnqqrdxvnfzi3l6dpw1917cvsbj2v-Reposilite-3.6.6 \
  /nix/store/d786gmnf58ksch7vdll7gpj4djfkm4y3-swagger-3.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- reposilitePlugins.groovy
- reposilitePlugins.migration
- reposilitePlugins.prometheus
- reposilitePlugins.swagger
- reposilitePlugins.checksum
- reposilite

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- reposilitePlugins.checksum
- reposilitePlugins.migration
- reposilitePlugins.prometheus
- reposilitePlugins.swagger
- reposilitePlugins.groovy
- reposilite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- reposilite
- reposilitePlugins.checksum
- reposilitePlugins.groovy
- reposilitePlugins.migration
- reposilitePlugins.prometheus
- reposilitePlugins.swagger
