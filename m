From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4est: 2.8.7 -> 2.8.8
Date: Tue, 24 Nov 2026 05:58:34 +0000
Message-ID: <592264.c7123452208@nixpkgs.nixlore.dev>
In-Reply-To: <592264@nixpkgs.nixlore.dev>
References: <592264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592264#issuecomment-7123452208
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592264`
Commit: [`222e9e898b1bc2c8c135c25b5d7cd5678d6680d0`](https://github.com/NixOS/nixpkgs/commit/222e9e898b1bc2c8c135c25b5d7cd5678d6680d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/222e9e898b1bc2c8c135c25b5d7cd5678d6680d0..pull/592264/head))
Merge: [`6ccb806a4df84100d1d3e27cd8f4e0e7a749eee6`](https://github.com/NixOS/nixpkgs/commit/6ccb806a4df84100d1d3e27cd8f4e0e7a749eee6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45335129051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dyywl3hgfpgd6lg7y6sha8k41rqw3kcd-p4est-2.8.8 \
  /nix/store/lhqkk93n9ngpkfd0xxx2dsvsj2a5j3yk-p4est-2.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7zb6pbfnd532h2r0pk2ir3ismi26zq3-p4est-2.8.8 \
  /nix/store/3ww0ydlbq96klal4xp62fy5nz14yjhvm-p4est-2.8.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6s0c5nvwdypm1dijxiisjramrfcil6b-p4est-2.8.8 \
  /nix/store/xhyvdghpggsqh6k2nzksy9lhp6jsaj1k-p4est-2.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- p4est
- p4est-dbg

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- p4est
- p4est-dbg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- p4est
- p4est-dbg
