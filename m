From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.4.20 -> 3.4.21
Date: Sun, 22 Nov 2026 20:34:23 +0000
Message-ID: <591678.c7085379102@nixpkgs.nixlore.dev>
In-Reply-To: <591678@nixpkgs.nixlore.dev>
References: <591678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591678#issuecomment-7085379102
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591678`
Commit: [`74c7b5db8410a2f5a95a177264c594e759f4b250`](https://github.com/NixOS/nixpkgs/commit/74c7b5db8410a2f5a95a177264c594e759f4b250) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74c7b5db8410a2f5a95a177264c594e759f4b250..pull/591678/head))
Merge: [`4b4f281d5bb3ab0262756fd2b77559fcd5e82c0c`](https://github.com/NixOS/nixpkgs/commit/4b4f281d5bb3ab0262756fd2b77559fcd5e82c0c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45066303034/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a7458cxz2166v7jlx8fbrlx67z5ramhl-mtail-3.4.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zp4a7drhvma49jv6y28yahzlnfq1ps36-mtail-3.4.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4xfgxs861h3x6sisj2j0kcswf7ba6la-mtail-3.4.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mtail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mtail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mtail
