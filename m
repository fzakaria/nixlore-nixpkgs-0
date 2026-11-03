From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surfpool: 1.5.0 -> 1.7.0
Date: Tue, 03 Nov 2026 06:24:33 +0000
Message-ID: <582274.c6596986261@nixpkgs.nixlore.dev>
In-Reply-To: <582274@nixpkgs.nixlore.dev>
References: <582274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582274#issuecomment-6596986261
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582274`
Commit: [`88a947b5ff2506be328105f1da8e2aa0405f0c02`](https://github.com/NixOS/nixpkgs/commit/88a947b5ff2506be328105f1da8e2aa0405f0c02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88a947b5ff2506be328105f1da8e2aa0405f0c02..pull/582274/head))
Merge: [`ccc39140999cd9d262f41811bfcf57ba98bb332e`](https://github.com/NixOS/nixpkgs/commit/ccc39140999cd9d262f41811bfcf57ba98bb332e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41586860726/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvwl9rbd4ji3sc9vqraw09bbn5z92ps8-surfpool-cli-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs68y4dqrngrvpasa4434c6wz1k1hllz-surfpool-cli-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/02y5prdk0pbrq3a7rxkhqnid5avm2l18-surfpool-cli-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- surfpool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- surfpool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- surfpool
