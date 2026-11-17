From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-mongodb-exporter: 0.53.0 -> 0.54.0
Date: Tue, 17 Nov 2026 03:06:54 +0000
Message-ID: <588683.c6936818288@nixpkgs.nixlore.dev>
In-Reply-To: <588683@nixpkgs.nixlore.dev>
References: <588683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588683#issuecomment-6936818288
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588683`
Commit: [`3ff99169149c57bff489b4bf2e932b8c991c1519`](https://github.com/NixOS/nixpkgs/commit/3ff99169149c57bff489b4bf2e932b8c991c1519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ff99169149c57bff489b4bf2e932b8c991c1519..pull/588683/head))
Merge: [`7e3362bed343afa11701160bb280849183369379`](https://github.com/NixOS/nixpkgs/commit/7e3362bed343afa11701160bb280849183369379)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43982963889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x9b4ivcligivx532jmf622c74s6zabnl-mongodb_exporter-0.54.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mbvdih4ab3j48ycx9lgdbmc7331jkl7y-mongodb_exporter-0.54.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqydc5qk6axpbbs47vzmibi3ini9c849-mongodb_exporter-0.54.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-mongodb-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-mongodb-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-mongodb-exporter
