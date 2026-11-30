From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.azure-devops: 1.0.11 -> 1.0.12
Date: Mon, 30 Nov 2026 00:18:15 +0000
Message-ID: <595144.c7265148704@nixpkgs.nixlore.dev>
In-Reply-To: <595144@nixpkgs.nixlore.dev>
References: <595144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595144#issuecomment-7265148704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595144`
Commit: [`8a33c844c0d96b836df69c1399c131d946e851ff`](https://github.com/NixOS/nixpkgs/commit/8a33c844c0d96b836df69c1399c131d946e851ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a33c844c0d96b836df69c1399c131d946e851ff..pull/595144/head))
Merge: [`7fa771f0241ba7cee06e75023f90b611f3b8dc4e`](https://github.com/NixOS/nixpkgs/commit/7fa771f0241ba7cee06e75023f90b611f3b8dc4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46327340900/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gwm07bp34bl0x7sz8da9hwxpf5y9gy2-python3.14-azure-devops-1.0.12-dist \
  /nix/store/qla9z9232dnk6jq0im3clbavza9ip63n-python3.14-azure-devops-1.0.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cy152dxpyd6hwh7h5f5whmp1yxlai0sn-python3.14-azure-devops-1.0.12 \
  /nix/store/jdsi4b2q7ql8rf6bydw2j5b6xj3mwrf7-python3.14-azure-devops-1.0.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rn8apfxbvw06anpy902a18hlgqzyhm3-python3.14-azure-devops-1.0.12 \
  /nix/store/4f9i40w51m4svxdxq3jwlkcs1ygm31km-python3.14-azure-devops-1.0.12-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.azure-devops

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.azure-devops

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-cli-extensions.azure-devops
