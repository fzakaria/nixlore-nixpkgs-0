From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: 5.0.4 -> 6.0.0
Date: Fri, 23 Oct 2026 11:08:22 +0000
Message-ID: <553257.c6363504647@nixpkgs.nixlore.dev>
In-Reply-To: <553257@nixpkgs.nixlore.dev>
References: <553257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553257#issuecomment-6363504647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553257`
Commit: [`706f61c8c3abe1d9c39690d81917f8777495869a`](https://github.com/NixOS/nixpkgs/commit/706f61c8c3abe1d9c39690d81917f8777495869a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/706f61c8c3abe1d9c39690d81917f8777495869a..pull/553257/head))
Merge: [`8b8b451708e81ee1e794fc7350c61bd24dd562ea`](https://github.com/NixOS/nixpkgs/commit/8b8b451708e81ee1e794fc7350c61bd24dd562ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39940690859/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9nl22c3zzd6sv6a8fik559vbkcx7jw5-groovy-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vlii409ckhw37alnvrbsn21ckfhc8126-groovy-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4l4wrqcp9x8v98clccryhch3rs6m5gh1-groovy-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- groovy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- groovy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- groovy
