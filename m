From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfc: 2.0.0 -> 2.0.1
Date: Sat, 08 Aug 2026 06:18:07 +0000
Message-ID: <550396.c5224891868@nixpkgs.nixlore.dev>
In-Reply-To: <550396@nixpkgs.nixlore.dev>
References: <550396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550396#issuecomment-5224891868
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550396`
Commit: [`3d420c408ad51c165f07291ea5cfcdbee4dab1a7`](https://github.com/NixOS/nixpkgs/commit/3d420c408ad51c165f07291ea5cfcdbee4dab1a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d420c408ad51c165f07291ea5cfcdbee4dab1a7..pull/550396/head))
Merge: [`c303ddf99d549b56b6f1c240777b899c309a4f43`](https://github.com/NixOS/nixpkgs/commit/c303ddf99d549b56b6f1c240777b899c309a4f43)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31243449999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c0bbv6zn0ldrd0kw5krzvmjxilaj4w9d-rfc-2.0.1 \
  /nix/store/wbs6g5h275ivxpl1dc7yijynpdywmdnv-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i01glxni6mnb9nqbnb646m3c5w9jymnl-config-nix-unit \
  /nix/store/6250l39ch3297j7c5ydavv9wj4871y8b-rfc-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dvjfscyx6lklk73mgrkscy5v6i12v4dx-config-nix-unit \
  /nix/store/sqq05sbihzx192v3mwpq97xkyxdww6x3-rfc-2.0.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- rfc
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- rfc
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- rfc
- tests.config-nix-unit
