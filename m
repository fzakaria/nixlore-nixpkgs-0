From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orb: init at 0-unstable-2025-08-09
Date: Tue, 20 Oct 2026 03:08:54 +0000
Message-ID: <434150.c6282418660@nixpkgs.nixlore.dev>
In-Reply-To: <434150@nixpkgs.nixlore.dev>
References: <434150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434150#issuecomment-6282418660
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 434150`
Commit: [`8c10d99fd330aab985eac4b2e435452543696a63`](https://github.com/NixOS/nixpkgs/commit/8c10d99fd330aab985eac4b2e435452543696a63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c10d99fd330aab985eac4b2e435452543696a63..pull/434150/head))
Merge: [`7cd53782f884ef093511f8b9b6f050928070c011`](https://github.com/NixOS/nixpkgs/commit/7cd53782f884ef093511f8b9b6f050928070c011)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39362134325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wis5zcrv1b58v9ablwbsaryck0c9m9pa-orb-0-unstable-2025-08-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05hr4isc6vp2xsflng7qcmf6dc20b58n-orb-0-unstable-2025-08-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zm6kvi57d254xhkfwczafyrf28lmszil-orb-0-unstable-2025-08-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- orb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- orb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- orb
