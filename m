From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] contour: 0.6.3.8249 -> 0.7.0.8982, libunicode: 0.9.0 -> 0.9.3
Date: Wed, 07 Oct 2026 03:59:06 +0000
Message-ID: <569719.c6030613622@nixpkgs.nixlore.dev>
In-Reply-To: <569719@nixpkgs.nixlore.dev>
References: <569719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569719#issuecomment-6030613622
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569719`
Commit: [`df04d1e14861428d42a1a4859491ca6ebfec00ee`](https://github.com/NixOS/nixpkgs/commit/df04d1e14861428d42a1a4859491ca6ebfec00ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df04d1e14861428d42a1a4859491ca6ebfec00ee..pull/569719/head))
Merge: [`4b8a1ead0faf8a24c8b9d4e22f145542ae4fa2fb`](https://github.com/NixOS/nixpkgs/commit/4b8a1ead0faf8a24c8b9d4e22f145542ae4fa2fb)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/37567918287/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/3g7ldzgbh1yqn6aj1bp059wchc193cg3-contour-0.7.0.8982-terminfo \
  /nix/store/hp0jv7sgnmcp7jjchwlcbfcwgqrgy8yv-libunicode-0.9.3 \
  /nix/store/l8r5rwqihx6h6jgfbyagi9k36r9nvkv0-contour-0.7.0.8982
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/42v14az79hv50vv1677n3ihxqw2jyicv-libunicode-0.9.3 \
  /nix/store/a6hq05x0pk8sk28974vphlkxzx1yzfbi-contour-0.7.0.8982-terminfo \
  /nix/store/vg4dmcm5rif88r2m8sxz8j29fm03688g-contour-0.7.0.8982
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/6b6yiwj061mcjpimvbn4q3jz3ji3as4y-contour-0.7.0.8982 \
  /nix/store/7lb81i9k0izs30q3h6bg6r5jc1pvfy6r-contour-0.7.0.8982-terminfo \
  /nix/store/kx40g0d7aa74qasxnxwphh34fsvxhjgg-libunicode-0.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libunicode
- contour

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libunicode
- contour

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- contour
- libunicode
