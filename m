From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: 0.18.0 -> 0.18.2
Date: Sun, 29 Nov 2026 23:40:37 +0000
Message-ID: <595265.c7264640993@nixpkgs.nixlore.dev>
In-Reply-To: <595265@nixpkgs.nixlore.dev>
References: <595265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595265#issuecomment-7264640993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595265`
Commit: [`7a4a3067960584130df7c2049b365b05f6b0a312`](https://github.com/NixOS/nixpkgs/commit/7a4a3067960584130df7c2049b365b05f6b0a312) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a4a3067960584130df7c2049b365b05f6b0a312..pull/595265/head))
Merge: [`cd54663d89e2416c8532764053ff789ae1785d73`](https://github.com/NixOS/nixpkgs/commit/cd54663d89e2416c8532764053ff789ae1785d73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324177511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z77g4l78w92h8arx76dzncf2wv7qn313-boring-0.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9kxwlr8lb73fy80sskbin2sgrfcpm0x0-boring-0.18.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ikdc6q03bs6fmrhfw33hshj8j7lcg9g5-boring-0.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- boring
