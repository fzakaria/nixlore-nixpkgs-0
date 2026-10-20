From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyperscan: 0.8.2 -> 0.9.1
Date: Tue, 20 Oct 2026 12:43:05 +0000
Message-ID: <573509.c6291106224@nixpkgs.nixlore.dev>
In-Reply-To: <573509@nixpkgs.nixlore.dev>
References: <573509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573509#issuecomment-6291106224
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573509`
Commit: [`afcdcaf8aacc76ff21670476491eed3c0163d6ce`](https://github.com/NixOS/nixpkgs/commit/afcdcaf8aacc76ff21670476491eed3c0163d6ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afcdcaf8aacc76ff21670476491eed3c0163d6ce..pull/573509/head))
Merge: [`636f6979ec057f94cf9231a90112de48bc9838e6`](https://github.com/NixOS/nixpkgs/commit/636f6979ec057f94cf9231a90112de48bc9838e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39423825520/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/066yw8chahxbgg24xagbwpzf5kpkxkmr-python3.13-hyperscan-0.9.1 \
  /nix/store/y4szbk1c1jhy2hhzb71fg4k0hqhvldbl-python3.13-hyperscan-0.9.1-dist \
  /nix/store/lbcbylnfjraxws5idbasnqc14zi7swny-python3.14-hyperscan-0.9.1 \
  /nix/store/2fvgaky3kydgvgiklxzp4ab68zlwlwl4-babeldoc-0.6.4 \
  /nix/store/2ypyjych99jyxy6gam7ilp61i6z9lnzm-python3.14-hyperscan-0.9.1-dist \
  /nix/store/nyf66livxhccflaj64l1kh84rn930f0z-babeldoc-0.6.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.hyperscan
- python313Packages.hyperscan
- babeldoc

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
