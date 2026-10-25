From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-artifacts-credprovider: 2.0.1 -> 2.0.6
Date: Sun, 25 Oct 2026 15:25:45 +0000
Message-ID: <518807.c6399493344@nixpkgs.nixlore.dev>
In-Reply-To: <518807@nixpkgs.nixlore.dev>
References: <518807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518807#issuecomment-6399493344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518807`
Commit: [`1e92723216d01a51d94ffc14930915435a86e68f`](https://github.com/NixOS/nixpkgs/commit/1e92723216d01a51d94ffc14930915435a86e68f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e92723216d01a51d94ffc14930915435a86e68f..pull/518807/head))
Merge: [`3dfc1528e10e1b9201c340c34b0a6fb880b56b33`](https://github.com/NixOS/nixpkgs/commit/3dfc1528e10e1b9201c340c34b0a6fb880b56b33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40206401445/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33cq8n6hyccm3m9jc9qq3h6g0j5416b0-azure-artifacts-credprovider-2.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78882xsm0rd5jj5yxhaj6k6lbx6awa62-azure-artifacts-credprovider-2.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-artifacts-credprovider

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-artifacts-credprovider

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azure-artifacts-credprovider
