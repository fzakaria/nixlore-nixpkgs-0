From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge-unwrapped: 1.6.38 -> 1.6.44
Date: Thu, 19 Nov 2026 00:57:50 +0000
Message-ID: <589340.c6996319437@nixpkgs.nixlore.dev>
In-Reply-To: <589340@nixpkgs.nixlore.dev>
References: <589340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589340#issuecomment-6996319437
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589340`
Commit: [`192e7bbdca05d94cea4cdd705b45bbd38b808efd`](https://github.com/NixOS/nixpkgs/commit/192e7bbdca05d94cea4cdd705b45bbd38b808efd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/192e7bbdca05d94cea4cdd705b45bbd38b808efd..pull/589340/head))
Merge: [`7f18e501dfc26f87aa832b555e2d8542a250598a`](https://github.com/NixOS/nixpkgs/commit/7f18e501dfc26f87aa832b555e2d8542a250598a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44429355205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y74wcmmlqam2ybfn98hf21iqrq9kjll2-gauge-wrapped-1.6.43 \
  /nix/store/5mmf4dgv1kkrbm0qsxp7bdg0lnqv8dxq-gauge-1.6.43
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrcm1mfhbndvxchnv2b0gs6ry377dpd1-gauge-wrapped-1.6.43 \
  /nix/store/ccdn7l9w3abbh2cygkd8pqcr4gx2ipdy-gauge-1.6.43
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gauge-unwrapped
- gauge

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gauge-unwrapped
- gauge

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- gauge
- gauge-unwrapped
