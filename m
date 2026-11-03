From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bundle-licenses: 4.2.0 -> 5.0.0
Date: Tue, 03 Nov 2026 09:47:41 +0000
Message-ID: <581473.c6600373891@nixpkgs.nixlore.dev>
In-Reply-To: <581473@nixpkgs.nixlore.dev>
References: <581473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581473#issuecomment-6600373891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581473`
Commit: [`a2b303979ecf65e4f5197a432067201848e4eb73`](https://github.com/NixOS/nixpkgs/commit/a2b303979ecf65e4f5197a432067201848e4eb73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2b303979ecf65e4f5197a432067201848e4eb73..pull/581473/head))
Merge: [`5eda1275cb75036a9b11ebe388c99c8408e36072`](https://github.com/NixOS/nixpkgs/commit/5eda1275cb75036a9b11ebe388c99c8408e36072)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41611456945/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1dz4gd39i39nr92qp32xc1hf5cffxdv9-cargo-bundle-licenses-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yqg6xazv5kzmd3n96ad2300w1049b9an-cargo-bundle-licenses-5.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnbpqm570kylngqs18hz3kszf0mbynif-cargo-bundle-licenses-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-bundle-licenses

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-bundle-licenses

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-bundle-licenses
