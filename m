From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcatty: init at 1.1.80; mosh-catty: init at 0.1.8
Date: Sun, 16 Aug 2026 06:57:56 +0000
Message-ID: <552952.c5306218382@nixpkgs.nixlore.dev>
In-Reply-To: <552952@nixpkgs.nixlore.dev>
References: <552952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552952#issuecomment-5306218382
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552952`
Commit: [`c9c8a4bedf933402a2976e66aaad7d83f81f4be8`](https://github.com/NixOS/nixpkgs/commit/c9c8a4bedf933402a2976e66aaad7d83f81f4be8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9c8a4bedf933402a2976e66aaad7d83f81f4be8..pull/552952/head))
Merge: [`8e5d68490fde727bf038cf816c5a6f1a3b354a37`](https://github.com/NixOS/nixpkgs/commit/8e5d68490fde727bf038cf816c5a6f1a3b354a37)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31932276734/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/i4s2r8w3d19g9nh85w66vyy7crbagnwm-netcatty-1.1.80 \
  /nix/store/inaa6jmm1k3n8mr6pkpg2iaw2cpw4z9l-mosh-catty-0.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6nphda9lvqkpgx0xw7xmq719gaa7kwkd-mosh-catty-0.1.8 \
  /nix/store/cip83bchzskmrnf5kvbjj3srq1dxzk2l-netcatty-1.1.80
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- mosh-catty
- netcatty

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- mosh-catty
- netcatty

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- mosh-catty
- netcatty
