From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-homewizard-energy: 10.2.0 -> 10.4.1
Date: Fri, 27 Nov 2026 05:11:53 +0000
Message-ID: <593615.c7210431194@nixpkgs.nixlore.dev>
In-Reply-To: <593615@nixpkgs.nixlore.dev>
References: <593615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593615#issuecomment-7210431194
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593615`
Commit: [`e33e0a063e205830e99df3999fc2727ae3aea6d1`](https://github.com/NixOS/nixpkgs/commit/e33e0a063e205830e99df3999fc2727ae3aea6d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e33e0a063e205830e99df3999fc2727ae3aea6d1..pull/593615/head))
Merge: [`cbd21bb17ac8458568f20eae1a8221b8b43326f5`](https://github.com/NixOS/nixpkgs/commit/cbd21bb17ac8458568f20eae1a8221b8b43326f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45943691084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvh7vv24761smnpww06db56y1yfqhvmm-python3.14-python-homewizard-energy-10.4.0 \
  /nix/store/k28k5f8pwczw112x05vnwvkd7c5if5pp-python3.13-python-homewizard-energy-10.4.0-dist \
  /nix/store/w52asq4x3zf66dw776nfalzq6yah8ryg-python3.13-python-homewizard-energy-10.4.0 \
  /nix/store/9ryr9psdq1bjmxznhnbi73j5mzg56lks-python3.14-python-homewizard-energy-10.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nbf1jn9drhzrl8sm9c3m760a1165z82-python3.14-python-homewizard-energy-10.4.0 \
  /nix/store/invbfrilzf9q84p9dk0mav91m13n3x8p-python3.13-python-homewizard-energy-10.4.0 \
  /nix/store/328rr8mhvn6ic807y2f6r2737c0ryakk-python3.14-python-homewizard-energy-10.4.0-dist \
  /nix/store/h5cwdwci78gyf4563k255bgkvharf043-python3.13-python-homewizard-energy-10.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmxlw6xknvgxlj4lhsv75j20w8h0qr4r-python3.13-python-homewizard-energy-10.4.0-dist \
  /nix/store/p0f0gm2qcxbgfpa2psnk353lqyb888hs-python3.14-python-homewizard-energy-10.4.0-dist \
  /nix/store/8ccn1nmvlvqbyisjy2hxd8783bbbq662-python3.13-python-homewizard-energy-10.4.0 \
  /nix/store/lqmbcxd6gx6f3jb23a3dx3c0mhw73swa-python3.14-python-homewizard-energy-10.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.homewizard

  :white_check_mark: 2 packages built:

- python313Packages.python-homewizard-energy
- python314Packages.python-homewizard-energy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.homewizard

  :white_check_mark: 2 packages built:

- python313Packages.python-homewizard-energy
- python314Packages.python-homewizard-energy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-homewizard-energy
- python314Packages.python-homewizard-energy
