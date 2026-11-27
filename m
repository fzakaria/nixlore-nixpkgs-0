From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasm: 3.3.3 -> 3.3.4
Date: Fri, 27 Nov 2026 10:23:55 +0000
Message-ID: <593987.c7215836997@nixpkgs.nixlore.dev>
In-Reply-To: <593987@nixpkgs.nixlore.dev>
References: <593987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593987#issuecomment-7215836997
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593987`
Commit: [`72af93b4ec175f9cafed2fcd3a55ff62d0348a6f`](https://github.com/NixOS/nixpkgs/commit/72af93b4ec175f9cafed2fcd3a55ff62d0348a6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72af93b4ec175f9cafed2fcd3a55ff62d0348a6f..pull/593987/head))
Merge: [`91d9db6bc31ed5dd2177dd1d1c7bbe9849165cc7`](https://github.com/NixOS/nixpkgs/commit/91d9db6bc31ed5dd2177dd1d1c7bbe9849165cc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981022548/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzfljj2kw9hwcb44vbcrmm2sg55vb6db-rasm-3.3.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8js9cjx1ba0954ba84q2gaw1jmhhz2hj-rasm-3.3.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aydrrzsf0nfk8j46l6vx892il16dv9m0-rasm-3.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rasm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rasm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rasm
