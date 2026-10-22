From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghq: 1.10.1 -> 1.11.2
Date: Thu, 22 Oct 2026 07:59:10 +0000
Message-ID: <568562.c6335785177@nixpkgs.nixlore.dev>
In-Reply-To: <568562@nixpkgs.nixlore.dev>
References: <568562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568562#issuecomment-6335785177
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568562`
Commit: [`da9c1918bb2e6322ee57f03a257133d8cfc0a9be`](https://github.com/NixOS/nixpkgs/commit/da9c1918bb2e6322ee57f03a257133d8cfc0a9be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da9c1918bb2e6322ee57f03a257133d8cfc0a9be..pull/568562/head))
Merge: [`91099041689818b399453c3189e2b49321fa0401`](https://github.com/NixOS/nixpkgs/commit/91099041689818b399453c3189e2b49321fa0401)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39647836554/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ms7dj9ya21gh1vax4rl958nlnfnh4v6-ghq-1.11.2 \
  /nix/store/8a29h6afxh96gwgpjk44kq58qbs55k74-gst-5.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k90hm883yffyd56xpk2qfgi8m457mxdy-ghq-1.11.2 \
  /nix/store/1wqdgxwnxd3ljf970b3phw2889mgvcdm-gst-5.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ghq
- gst

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ghq
- gst

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ghq
- gst
