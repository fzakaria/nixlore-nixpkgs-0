From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsvpn: 0.1.5 -> 1.0.0
Date: Tue, 24 Nov 2026 06:15:02 +0000
Message-ID: <592163.c7123739579@nixpkgs.nixlore.dev>
In-Reply-To: <592163@nixpkgs.nixlore.dev>
References: <592163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592163#issuecomment-7123739579
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592163`
Commit: [`3bb73d725edf388c64335158f233d910059d93d5`](https://github.com/NixOS/nixpkgs/commit/3bb73d725edf388c64335158f233d910059d93d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bb73d725edf388c64335158f233d910059d93d5..pull/592163/head))
Merge: [`adab501a211cd55532ebff8ab96c2e8e8a9e7e59`](https://github.com/NixOS/nixpkgs/commit/adab501a211cd55532ebff8ab96c2e8e8a9e7e59)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45337732033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aga61brw3fzrmvx5gl2kzs2pacf4aj4k-dsvpn-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nv34khh7b2ch881zmha4h9rcl4jbcx5s-dsvpn-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3idvc8bv9kpbcam0059m5xsd32sfsfnx-dsvpn-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dsvpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dsvpn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dsvpn
