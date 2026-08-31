From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: 0.9.0 -> 0.10.0
Date: Mon, 31 Aug 2026 20:03:15 +0000
Message-ID: <558196.c5483821447@nixpkgs.nixlore.dev>
In-Reply-To: <558196@nixpkgs.nixlore.dev>
References: <558196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558196#issuecomment-5483821447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558196`
Commit: [`c1ae62e0f929f9dc2599a3429cc075ce8331a727`](https://github.com/NixOS/nixpkgs/commit/c1ae62e0f929f9dc2599a3429cc075ce8331a727) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1ae62e0f929f9dc2599a3429cc075ce8331a727..pull/558196/head))
Merge: [`e80ac3c9d04f5786fe45061ce1816610451b5002`](https://github.com/NixOS/nixpkgs/commit/e80ac3c9d04f5786fe45061ce1816610451b5002)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/33433204600/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qyn69j0f68b9lmch7h83xf2lh3sjdj2c-jsongrep-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxndra68ai1zxswxs2znk44k8alh96wx-jsongrep-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50rchlndbq7g6jk19ndbfmmr26dam7n1-jsongrep-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jsongrep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jsongrep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsongrep
