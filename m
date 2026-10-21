From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: 2.8.0 -> 2.11.0
Date: Wed, 21 Oct 2026 06:31:21 +0000
Message-ID: <570732.c6309656435@nixpkgs.nixlore.dev>
In-Reply-To: <570732@nixpkgs.nixlore.dev>
References: <570732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570732#issuecomment-6309656435
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570732`
Commit: [`2b6e91303c73a01329c336126c404935cd3aa000`](https://github.com/NixOS/nixpkgs/commit/2b6e91303c73a01329c336126c404935cd3aa000) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b6e91303c73a01329c336126c404935cd3aa000..pull/570732/head))
Merge: [`0dcee2143acb46610314a4ebafe19e56813946ce`](https://github.com/NixOS/nixpkgs/commit/0dcee2143acb46610314a4ebafe19e56813946ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39555601918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vjiiixbw4ikb94midr6zhjb7f4ffj92p-await-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr0k0inz8pvdcmsnl27c8j9al7lk43lx-await-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/94y3dccw57sz1a199vc8j0q30jcwfzcp-await-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- await

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- await

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- await
