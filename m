From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4est-dbg: 2.8.7 -> 2.8.8
Date: Tue, 24 Nov 2026 05:49:18 +0000
Message-ID: <592267.c7123306340@nixpkgs.nixlore.dev>
In-Reply-To: <592267@nixpkgs.nixlore.dev>
References: <592267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592267#issuecomment-7123306340
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592267`
Commit: [`e0052a2d4395d97878911f27a97fa1e915d8f58f`](https://github.com/NixOS/nixpkgs/commit/e0052a2d4395d97878911f27a97fa1e915d8f58f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0052a2d4395d97878911f27a97fa1e915d8f58f..pull/592267/head))
Merge: [`722b5b3f3f15097028cdf460083a71ddbb2e5488`](https://github.com/NixOS/nixpkgs/commit/722b5b3f3f15097028cdf460083a71ddbb2e5488)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45334420150/attempts/1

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
