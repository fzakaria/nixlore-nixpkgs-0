From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: 2026.07.1 -> 2026.11.1
Date: Wed, 18 Nov 2026 20:23:44 +0000
Message-ID: <589771.c6990563842@nixpkgs.nixlore.dev>
In-Reply-To: <589771@nixpkgs.nixlore.dev>
References: <589771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589771#issuecomment-6990563842
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589771`
Commit: [`f4e702f5fcf929053c4197ae2cd91c3ac740827d`](https://github.com/NixOS/nixpkgs/commit/f4e702f5fcf929053c4197ae2cd91c3ac740827d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4e702f5fcf929053c4197ae2cd91c3ac740827d..pull/589771/head))
Merge: [`70a4e0008f99a2167e071b90e5aff62bc108caf5`](https://github.com/NixOS/nixpkgs/commit/70a4e0008f99a2167e071b90e5aff62bc108caf5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44387479839/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwj7y68nrjj1avwp2ckcpv71r67vj05y-python3.13-aioptdevices-2026.11.1 \
  /nix/store/kxif493vhgsw2kmvkx1ayc7zhbicivjp-homeassistant-test-ptdevices-2026.11.1 \
  /nix/store/7fn9hl9z34yrkh1rhdshcyqgdg7kid13-python3.14-aioptdevices-2026.11.1-dist \
  /nix/store/dgrpn904yzi6rd2nd3r8kb5n292va0px-python3.13-aioptdevices-2026.11.1-dist \
  /nix/store/xy7ixbjisnyvnvwcby1qlfp49mgrmx4d-python3.14-aioptdevices-2026.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84i9nfw2abkclj89fd2drwimjwzb4yv1-python3.14-aioptdevices-2026.11.1 \
  /nix/store/p3yrr8xpzjamgcsscwpw3qgsw54bbl08-python3.14-aioptdevices-2026.11.1-dist \
  /nix/store/p38qc274ys2ms5arc2zrsbj12ff3i980-homeassistant-test-ptdevices-2026.11.1 \
  /nix/store/bkc520q3hinwrbg9iisg5vwpfxrg404f-python3.13-aioptdevices-2026.11.1-dist \
  /nix/store/k7xvv68cip5280dk1n0clx2kz441pfvj-python3.13-aioptdevices-2026.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aioptdevices
- python313Packages.aioptdevices
- tests.home-assistant-components.ptdevices

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.aioptdevices
- python314Packages.aioptdevices
- tests.home-assistant-components.ptdevices

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.aioptdevices
- python314Packages.aioptdevices
