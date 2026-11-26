From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfolia: 2.22 -> 2.23
Date: Thu, 26 Nov 2026 02:07:08 +0000
Message-ID: <593176.c7180477637@nixpkgs.nixlore.dev>
In-Reply-To: <593176@nixpkgs.nixlore.dev>
References: <593176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593176#issuecomment-7180477637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593176`
Commit: [`b083c0f9e91055d1ceef2812b460a8184970f49c`](https://github.com/NixOS/nixpkgs/commit/b083c0f9e91055d1ceef2812b460a8184970f49c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b083c0f9e91055d1ceef2812b460a8184970f49c..pull/593176/head))
Merge: [`19e3ee5990e1178a7740abd3718524b5e0030a18`](https://github.com/NixOS/nixpkgs/commit/19e3ee5990e1178a7740abd3718524b5e0030a18)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739064253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pxcmww7a023363ywsm75yb83ijjcdf2-ucto-0.37 \
  /nix/store/ipmw36zp28jpcgz6is73ggcvxaszbxbg-frog-0.34 \
  /nix/store/aa8981x1bdgavi38jfqn41wnxa7673fp-libfolia-2.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkvpd8zyxnpgssqygixr6ds2bfannhr0-frog-0.34 \
  /nix/store/d2cxgincdi34f8sr9gig05k8ay4ydpsb-ucto-0.37 \
  /nix/store/dlbwfq82nh71gmhahq68mfpsg1wj1h83-libfolia-2.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0s80fdma70kailfaq7dx5w8a0dkhvkc8-frog-0.34 \
  /nix/store/i81kinjag00r874qk63r1gmpm5h8v2f3-libfolia-2.23 \
  /nix/store/07jg3pfsahqd2a4kkqhpvhic9vybky91-ucto-0.37
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libfolia
- ucto
- frog

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libfolia
- ucto
- frog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- frog
- libfolia
- ucto
