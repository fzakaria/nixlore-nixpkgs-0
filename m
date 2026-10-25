From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yara-x: 1.21.0 -> 1.22.0
Date: Sun, 25 Oct 2026 09:37:42 +0000
Message-ID: <578137.c6396036511@nixpkgs.nixlore.dev>
In-Reply-To: <578137@nixpkgs.nixlore.dev>
References: <578137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578137#issuecomment-6396036511
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578137`
Commit: [`d448c88c8378da6fce08f97117adfa06d54151de`](https://github.com/NixOS/nixpkgs/commit/d448c88c8378da6fce08f97117adfa06d54151de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d448c88c8378da6fce08f97117adfa06d54151de..pull/578137/head))
Merge: [`4ddc1ed61646adc504fad085c4c0731f6401e85f`](https://github.com/NixOS/nixpkgs/commit/4ddc1ed61646adc504fad085c4c0731f6401e85f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40180065089/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23d50vssyj0kcl4wdvz2g40vcdm172ij-python3.14-yara-x-1.22.0 \
  /nix/store/zqr2855c5821l3a89lrrji9qdw7jiacd-python3.14-yara-x-1.22.0-dist \
  /nix/store/5fjhhiilbvi6hpvgfifi3c9nbp9mq4v1-python3.13-yara-x-1.22.0 \
  /nix/store/rjmfs1dq9pq7yr01ksc836gb22ip1ccg-python3.13-yara-x-1.22.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0znjxlc22x83ff56bykamyrd2v881ix0-python3.14-yara-x-1.22.0 \
  /nix/store/zr42qfk18bsl9yn1l4r1fg95ffssciil-python3.13-yara-x-1.22.0 \
  /nix/store/iqm3742xvwg17m0d40a9ic393pd0gq6i-python3.13-yara-x-1.22.0-dist \
  /nix/store/5ncvc55ib65fds6s4p0icjv04k2iil72-python3.14-yara-x-1.22.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wy7cghz1qmsis1m6klk3g26i79j637lm-python3.13-yara-x-1.22.0-dist \
  /nix/store/0jffpn8qaa0bqq2rzpkyvmzx3hq93zik-python3.14-yara-x-1.22.0-dist \
  /nix/store/dff0994w1zzy03wkxnwb273qil010qq5-python3.13-yara-x-1.22.0 \
  /nix/store/4lcp7xw5w1226ka5ag6r6faw6m411vrl-python3.14-yara-x-1.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.yara-x
- python313Packages.yara-x

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.yara-x
- python313Packages.yara-x

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.yara-x
- python314Packages.yara-x
