From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: 0.2.7 -> 0.2.8
Date: Tue, 24 Nov 2026 07:51:35 +0000
Message-ID: <591826.c7125450782@nixpkgs.nixlore.dev>
In-Reply-To: <591826@nixpkgs.nixlore.dev>
References: <591826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591826#issuecomment-7125450782
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591826`
Commit: [`16e286a69f923bcc1da2d608128d6d6ae5344ea2`](https://github.com/NixOS/nixpkgs/commit/16e286a69f923bcc1da2d608128d6d6ae5344ea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16e286a69f923bcc1da2d608128d6d6ae5344ea2..pull/591826/head))
Merge: [`5f29a8d0b1fb408348c2d125a93661fef249bb32`](https://github.com/NixOS/nixpkgs/commit/5f29a8d0b1fb408348c2d125a93661fef249bb32)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45349634602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfidgx4psv3wdjdlw04k6il55j7k95ql-angrr-0.2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9a925sw13y2vqck17v1qlhf7p732da2-angrr-0.2.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2lwyak178cb92x8z0hl3pax3l0ha22bk-angrr-0.2.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- angrr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- angrr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- angrr
