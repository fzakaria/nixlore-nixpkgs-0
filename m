From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: 2026-10-01 -> 2026-10-15
Date: Mon, 19 Oct 2026 11:08:43 +0000
Message-ID: <575726.c6265799710@nixpkgs.nixlore.dev>
In-Reply-To: <575726@nixpkgs.nixlore.dev>
References: <575726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575726#issuecomment-6265799710
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575726`
Commit: [`298cd1ab152782367501cdba5f1d9b7526bdb1a8`](https://github.com/NixOS/nixpkgs/commit/298cd1ab152782367501cdba5f1d9b7526bdb1a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/298cd1ab152782367501cdba5f1d9b7526bdb1a8..pull/575726/head))
Merge: [`ee838e7973570e32008be238167fbb8a3358aad4`](https://github.com/NixOS/nixpkgs/commit/ee838e7973570e32008be238167fbb8a3358aad4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39241737252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ix34ih1rl540khjf09gc4l9wmvimvmyf-buck2-2026-10-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iydls28zsg0ncqh664mkfvdkmy8dz8jq-buck2-2026-10-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3rjrwlq5f7avqb1b1gsf8fcx0lqfs3wr-buck2-2026-10-15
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
