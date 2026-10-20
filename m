From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.124.0 -> 2.131.0
Date: Tue, 20 Oct 2026 05:13:28 +0000
Message-ID: <574832.c6283920383@nixpkgs.nixlore.dev>
In-Reply-To: <574832@nixpkgs.nixlore.dev>
References: <574832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574832#issuecomment-6283920383
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574832`
Commit: [`d7839b100f2b2ddc3d75524b1999dd3f869779ca`](https://github.com/NixOS/nixpkgs/commit/d7839b100f2b2ddc3d75524b1999dd3f869779ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7839b100f2b2ddc3d75524b1999dd3f869779ca..pull/574832/head))
Merge: [`cfcad39236cc9590892c25566b7d2a12aada39e7`](https://github.com/NixOS/nixpkgs/commit/cfcad39236cc9590892c25566b7d2a12aada39e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39371677414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bskyv29q2rgpzq53xqidrrhfjgm7nz3-jfrog-cli-2.127.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c0h6q168f1kiwcpx0m18m83y3nfpfrc-jfrog-cli-2.127.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9x6nc35jx710ldlbkhxzkmn67v1wslz-jfrog-cli-2.127.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jfrog-cli
