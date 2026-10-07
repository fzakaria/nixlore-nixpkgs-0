From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: use system `oniguruma`
Date: Wed, 07 Oct 2026 08:30:35 +0000
Message-ID: <571211.c6034103605@nixpkgs.nixlore.dev>
In-Reply-To: <571211@nixpkgs.nixlore.dev>
References: <571211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571211#issuecomment-6034103605
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 571211`
Commit: [`4a4818cab037b7fa025da4ecc1fc982930914bb1`](https://github.com/NixOS/nixpkgs/commit/4a4818cab037b7fa025da4ecc1fc982930914bb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a4818cab037b7fa025da4ecc1fc982930914bb1..pull/571211/head))
Merge: [`816c6d84ed6099245d76582f910965510de9803a`](https://github.com/NixOS/nixpkgs/commit/816c6d84ed6099245d76582f910965510de9803a)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/37591325073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ff44zn2sjmgaddp1fgsj2dl4l05s4bza-yazi-26.9.1 \
  /nix/store/6xv6b1bx0fyqpj3x9asgv4g2ac3zdgkg-yazi-26.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cc5blfllbl0x7412dpb8x9skgg1mghll-yazi-26.9.1 \
  /nix/store/b4zamf9bfvi08c5044j813w3phf3v7z5-yazi-26.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6i6vpwgsr582jdzv5cb99d1ndy1kvxxd-yazi-26.9.1 \
  /nix/store/j5nhzb85dnffk8zv0yiwwrgjm1hs1srp-yazi-26.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yazi-unwrapped
- yazi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yazi-unwrapped
- yazi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yazi
- yazi-unwrapped
