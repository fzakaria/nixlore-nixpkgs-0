From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.15.3 -> 1.16.0
Date: Sat, 28 Nov 2026 03:13:50 +0000
Message-ID: <594379.c7232902608@nixpkgs.nixlore.dev>
In-Reply-To: <594379@nixpkgs.nixlore.dev>
References: <594379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594379#issuecomment-7232902608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594379`
Commit: [`698c2b6e8e5656f6a0dbdca9c49abf43b3ee049a`](https://github.com/NixOS/nixpkgs/commit/698c2b6e8e5656f6a0dbdca9c49abf43b3ee049a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/698c2b6e8e5656f6a0dbdca9c49abf43b3ee049a..pull/594379/head))
Merge: [`1e6c3e6bc67357e120a55a4357dbba50b512f2c9`](https://github.com/NixOS/nixpkgs/commit/1e6c3e6bc67357e120a55a4357dbba50b512f2c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46100930664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0mp95lg5n6k9ymgqhnkskazamvynn36g-opengist-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82hk3g2hcybd8v6ny9kayall6n0bvn7q-opengist-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cqqdq1p5p5sybn8zmv6w8csyfkdwjd1-opengist-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opengist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opengist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opengist
