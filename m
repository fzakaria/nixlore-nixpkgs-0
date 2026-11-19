From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousam: 2.0.2 -> 3.1.0
Date: Thu, 19 Nov 2026 00:54:38 +0000
Message-ID: <589814.c6996263767@nixpkgs.nixlore.dev>
In-Reply-To: <589814@nixpkgs.nixlore.dev>
References: <589814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589814#issuecomment-6996263767
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589814`
Commit: [`7df082dea02388de22f39cdce7956b8374b05d1c`](https://github.com/NixOS/nixpkgs/commit/7df082dea02388de22f39cdce7956b8374b05d1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7df082dea02388de22f39cdce7956b8374b05d1c..pull/589814/head))
Merge: [`9017e51980e33dd37add7ff84974edf9a58139c6`](https://github.com/NixOS/nixpkgs/commit/9017e51980e33dd37add7ff84974edf9a58139c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44428968450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psnzcfa3wr24b58zvzharaxrg5xg50nf-mousam-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wafzkp7xr0c4vlhgh1mfa37zfb9hril2-mousam-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wca8sskq4i1fvy4pg478kfhcdpv5apxn-mousam-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mousam

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mousam

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mousam
