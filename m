From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: 2.37.2 -> 2.38.1
Date: Sat, 21 Nov 2026 22:12:32 +0000
Message-ID: <591383.c7070016532@nixpkgs.nixlore.dev>
In-Reply-To: <591383@nixpkgs.nixlore.dev>
References: <591383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591383#issuecomment-7070016532
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591383`
Commit: [`2fea9891f494dfc21760bfcfc5e2a53dcd4387b1`](https://github.com/NixOS/nixpkgs/commit/2fea9891f494dfc21760bfcfc5e2a53dcd4387b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fea9891f494dfc21760bfcfc5e2a53dcd4387b1..pull/591383/head))
Merge: [`702bda9ab104a4101df5e81002aa8679b2392483`](https://github.com/NixOS/nixpkgs/commit/702bda9ab104a4101df5e81002aa8679b2392483)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954436766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mssjil8acj3z5sc5c6z5rr1z9c22g7kw-ntfy-sh-2.38.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i237zl2z2y16bl1bc2cpa988lakskc1x-ntfy-sh-2.38.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rs4x4d9zidvb2xqc47qdh6nrclzxipqx-ntfy-sh-2.38.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ntfy-sh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ntfy-sh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ntfy-sh
