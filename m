From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfstests: 2026.09.02 -> 2026.09.22
Date: Thu, 22 Oct 2026 01:20:56 +0000
Message-ID: <566938.c6330358782@nixpkgs.nixlore.dev>
In-Reply-To: <566938@nixpkgs.nixlore.dev>
References: <566938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566938#issuecomment-6330358782
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566938`
Commit: [`5da7d30d5505cc89aa73b48cd8cdec3b672cd3b2`](https://github.com/NixOS/nixpkgs/commit/5da7d30d5505cc89aa73b48cd8cdec3b672cd3b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5da7d30d5505cc89aa73b48cd8cdec3b672cd3b2..pull/566938/head))
Merge: [`a2b3472bf11d38f1714dd9ea2f8d2a09e347f7af`](https://github.com/NixOS/nixpkgs/commit/a2b3472bf11d38f1714dd9ea2f8d2a09e347f7af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39704652049/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs343jwz3zmpfdbjpc0cfzk420zj1r4n-xfstests-2026.09.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4m600as24zx3bp00667vhcqvifmamnmr-xfstests-2026.09.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfstests

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfstests

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
