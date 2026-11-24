From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: 2026-11-01 -> 2026-11-15
Date: Tue, 24 Nov 2026 21:43:41 +0000
Message-ID: <592495.c7145309309@nixpkgs.nixlore.dev>
In-Reply-To: <592495@nixpkgs.nixlore.dev>
References: <592495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592495#issuecomment-7145309309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592495`
Commit: [`f5bb4b6cb3534ecd72a521396542d99fc55ae40a`](https://github.com/NixOS/nixpkgs/commit/f5bb4b6cb3534ecd72a521396542d99fc55ae40a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5bb4b6cb3534ecd72a521396542d99fc55ae40a..pull/592495/head))
Merge: [`1711038f0f369714d439918623f6ea4f8d10e0d2`](https://github.com/NixOS/nixpkgs/commit/1711038f0f369714d439918623f6ea4f8d10e0d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45491704309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyz0xpg7728p9k93d13khwj3szlm7jyh-buck2-2026-11-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6a8z2iscw73rclhbfd2w0nzp9ds5g3sd-buck2-2026-11-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8q3n4634p4i27rya92qpqlj6n445gaas-buck2-2026-11-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buck2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buck2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buck2
