From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 6.4.0 -> 6.5.0
Date: Wed, 04 Nov 2026 08:17:32 +0000
Message-ID: <581560.c6626071887@nixpkgs.nixlore.dev>
In-Reply-To: <581560@nixpkgs.nixlore.dev>
References: <581560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581560#issuecomment-6626071887
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 581560`
Commit: [`7cbd027677dd0949b748d9fa6100d0a87c0ac3e1`](https://github.com/NixOS/nixpkgs/commit/7cbd027677dd0949b748d9fa6100d0a87c0ac3e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cbd027677dd0949b748d9fa6100d0a87c0ac3e1..pull/581560/head))
Merge: [`5ae9fe75970a7af52197a0fe5a6707b75fde10a8`](https://github.com/NixOS/nixpkgs/commit/5ae9fe75970a7af52197a0fe5a6707b75fde10a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41796544028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q17j965x2r4v5y35dgdnyhh62fcapkp3-minizinc-ide-2.10.1 \
  /nix/store/1zyhlfd4nfwfisarqr7d411k6035z2ji-minizinc-2.10.1 \
  /nix/store/7xj63xqyz439ijn64z7f8drg5bnprxzq-gecode-6.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mz0ns91vgzpvlxqc6fqaa5r40nibpby4-minizinc-ide-2.10.1 \
  /nix/store/p5li4ywnsw7a5gi22fpb70aivg6p4rb6-gecode-6.5.0 \
  /nix/store/4r67fdshsf834rcd4abvs1gfzinjip94-minizinc-2.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gecode
- minizinc
- minizinc-ide

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gecode
- minizinc
- minizinc-ide

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gecode
- minizinc
- minizinc-ide
