From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centrifugo: 6.9.6 -> 6.9.7
Date: Thu, 22 Oct 2026 07:12:20 +0000
Message-ID: <568936.c6334999645@nixpkgs.nixlore.dev>
In-Reply-To: <568936@nixpkgs.nixlore.dev>
References: <568936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568936#issuecomment-6334999645
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568936`
Commit: [`625a5a59921f588308766dedcb5f2dab49cb4570`](https://github.com/NixOS/nixpkgs/commit/625a5a59921f588308766dedcb5f2dab49cb4570) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/625a5a59921f588308766dedcb5f2dab49cb4570..pull/568936/head))
Merge: [`2d9f520653d8aa99e4c525b7430e4290bb473573`](https://github.com/NixOS/nixpkgs/commit/2d9f520653d8aa99e4c525b7430e4290bb473573)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39631411996/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/956c4i71l7087afvrfchxzziv14h53ss-centrifugo-6.9.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/881pz2p8kpalrff3lysmcr2ng3hdqwbk-centrifugo-6.9.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- centrifugo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- centrifugo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- centrifugo
