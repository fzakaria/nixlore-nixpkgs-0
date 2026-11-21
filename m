From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ab-av1: 0.11.7 -> 0.12.0
Date: Sat, 21 Nov 2026 23:38:10 +0000
Message-ID: <591105.c7071003810@nixpkgs.nixlore.dev>
In-Reply-To: <591105@nixpkgs.nixlore.dev>
References: <591105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591105#issuecomment-7071003810
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591105`
Commit: [`b3482807a39725e11f21dac4afe1f75f067063ff`](https://github.com/NixOS/nixpkgs/commit/b3482807a39725e11f21dac4afe1f75f067063ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3482807a39725e11f21dac4afe1f75f067063ff..pull/591105/head))
Merge: [`bb0e9bfcdf9c328c708cf6548b951afb30679ace`](https://github.com/NixOS/nixpkgs/commit/bb0e9bfcdf9c328c708cf6548b951afb30679ace)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44961992230/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d2wzjp9cqz8qisig5bc3p8iabz4r12n1-ab-av1-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grpmizg7irmlmcfslm251l1v4iqnyc11-ab-av1-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/257gvx3k23izc82972ijsdcp02qp79vq-ab-av1-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ab-av1

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ab-av1

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ab-av1
