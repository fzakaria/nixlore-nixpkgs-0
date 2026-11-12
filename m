From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptakube: 1.22.1 -> 1.22.3
Date: Thu, 12 Nov 2026 19:59:43 +0000
Message-ID: <586915.c6834462735@nixpkgs.nixlore.dev>
In-Reply-To: <586915@nixpkgs.nixlore.dev>
References: <586915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586915#issuecomment-6834462735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586915`
Commit: [`49a07f28a07a48a67745c4399c372ffc9017154d`](https://github.com/NixOS/nixpkgs/commit/49a07f28a07a48a67745c4399c372ffc9017154d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49a07f28a07a48a67745c4399c372ffc9017154d..pull/586915/head))
Merge: [`b451e9fa0978c5c5085a76741b888b521b52bb92`](https://github.com/NixOS/nixpkgs/commit/b451e9fa0978c5c5085a76741b888b521b52bb92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43278293235/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcaq8mpzglpkahi9zjjkm7ywvj9ghrdp-aptakube-1.22.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jz113l8m4a6469p3pjrp9fnwkag9x7yi-aptakube-1.22.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aptakube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aptakube
