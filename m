From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuna: 1.980 -> 1.992
Date: Sat, 07 Nov 2026 06:57:58 +0000
Message-ID: <584285.c6703638552@nixpkgs.nixlore.dev>
In-Reply-To: <584285@nixpkgs.nixlore.dev>
References: <584285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584285#issuecomment-6703638552
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584285`
Commit: [`1bddc5317fd3bf5a6113e1fc486735eb57bbda47`](https://github.com/NixOS/nixpkgs/commit/1bddc5317fd3bf5a6113e1fc486735eb57bbda47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bddc5317fd3bf5a6113e1fc486735eb57bbda47..pull/584285/head))
Merge: [`65f5df5c8ce4ed8e0cf7218a069bf0462562fac4`](https://github.com/NixOS/nixpkgs/commit/65f5df5c8ce4ed8e0cf7218a069bf0462562fac4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348408437/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7ni9spbfxw3zc9cdpvxd8ph25vggm5i-kuna-1.992
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qx1vfrsa0iya9ch0863hj1imr1kvnqpg-kuna-1.992
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4i2n5yskrf969gfddrc89yiggapkpv7-kuna-1.992
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kuna

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kuna

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kuna
