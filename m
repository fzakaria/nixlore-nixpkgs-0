From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: 4.2.4 -> 4.3.0
Date: Wed, 18 Nov 2026 21:14:43 +0000
Message-ID: <589679.c6991837114@nixpkgs.nixlore.dev>
In-Reply-To: <589679@nixpkgs.nixlore.dev>
References: <589679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589679#issuecomment-6991837114
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589679`
Commit: [`938d5c78685c59909e09b24c099a7b3dcf02cdd7`](https://github.com/NixOS/nixpkgs/commit/938d5c78685c59909e09b24c099a7b3dcf02cdd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/938d5c78685c59909e09b24c099a7b3dcf02cdd7..pull/589679/head))
Merge: [`d8f79d0b027987745c1ab924deaa9b0b06025ff9`](https://github.com/NixOS/nixpkgs/commit/d8f79d0b027987745c1ab924deaa9b0b06025ff9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44397834702/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xksvf4vnlw3fbga4hs7y23f68ncgdlag-elan-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yan7a16gyqd4nys2fk8ky7jz4g6xxgxv-elan-4.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0p34l2zcsf7628432pp702i3ncjcgs9-elan-4.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elan
