From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-overriden-nixos: 4.4.1 -> 4.6.0
Date: Fri, 30 Oct 2026 17:27:01 +0000
Message-ID: <494460.c6529048441@nixpkgs.nixlore.dev>
In-Reply-To: <494460@nixpkgs.nixlore.dev>
References: <494460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494460#issuecomment-6529048441
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 494460`
Commit: [`c192ab782504416dbd205a1810091a4966fdcf89`](https://github.com/NixOS/nixpkgs/commit/c192ab782504416dbd205a1810091a4966fdcf89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c192ab782504416dbd205a1810091a4966fdcf89..pull/494460/head))
Merge: [`a3c10a0c4971cb707b8533ab079d88c912e91df4`](https://github.com/NixOS/nixpkgs/commit/a3c10a0c4971cb707b8533ab079d88c912e91df4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41097646091/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60psg98w2q7crvzv6jl6cl6axh9dk72k-singularity-ce-4.6.0 \
  /nix/store/fkl5ai3lk8zmx45j337bd4dxs356lhk0-udocker-1.3.17 \
  /nix/store/x8qw7j3fi60q170axkiwdj8h9aw19aj2-singularity-ce-4.6.0 \
  /nix/store/7440k77f2ppx1c8nyywdkb5lafxz3b8m-udocker-1.3.17-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68smmz572bs6h325pjyz1hdi8qc8wank-singularity-ce-4.6.0 \
  /nix/store/h55c0rjjz5dcbxs2gkwryxcbz888cs0g-udocker-1.3.17 \
  /nix/store/f65qv7fqfkbmg3h5p19zn1k87fwsnrm9-udocker-1.3.17-dist \
  /nix/store/qqy55khkaw3k4czwhw4myj3rzi4pmav8-singularity-ce-4.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- singularity
- singularity-overriden-nixos
- udocker

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- singularity
- singularity-overriden-nixos
- udocker
