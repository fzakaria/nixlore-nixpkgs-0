From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mboxshell: 1.2.2 -> 1.4.1
Date: Sat, 14 Nov 2026 23:10:39 +0000
Message-ID: <588328.c6885687419@nixpkgs.nixlore.dev>
In-Reply-To: <588328@nixpkgs.nixlore.dev>
References: <588328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588328#issuecomment-6885687419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588328`
Commit: [`38fcf77d10d1cac584f8bc2f4ff96f210db3d2ab`](https://github.com/NixOS/nixpkgs/commit/38fcf77d10d1cac584f8bc2f4ff96f210db3d2ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38fcf77d10d1cac584f8bc2f4ff96f210db3d2ab..pull/588328/head))
Merge: [`7c2078d68a8e9b67d1a8e9ef9cd8d59debddb141`](https://github.com/NixOS/nixpkgs/commit/7c2078d68a8e9b67d1a8e9ef9cd8d59debddb141)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648106118/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc7as0sb8bskz5sr9lq1g96jlvxy6jr1-mboxshell-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3nbrbyavvnz1x13lcpik2w0k1gl1jhy-mboxshell-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gplxrwxkcczr7mjgknx8gqrkz7md012x-mboxshell-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mboxshell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mboxshell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mboxshell
