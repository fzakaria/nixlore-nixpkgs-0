From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libansilove: 1.4.3 -> 1.4.7
Date: Fri, 06 Nov 2026 04:13:37 +0000
Message-ID: <582578.c6676694008@nixpkgs.nixlore.dev>
In-Reply-To: <582578@nixpkgs.nixlore.dev>
References: <582578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582578#issuecomment-6676694008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582578`
Commit: [`31716c13af2a4014cb269c30fdd01284357205e3`](https://github.com/NixOS/nixpkgs/commit/31716c13af2a4014cb269c30fdd01284357205e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31716c13af2a4014cb269c30fdd01284357205e3..pull/582578/head))
Merge: [`53774cf8abb4d0d99e8c9c4ae1ab806f544c6275`](https://github.com/NixOS/nixpkgs/commit/53774cf8abb4d0d99e8c9c4ae1ab806f544c6275)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42160742243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6d8f1qw67zblla563mipafw6pb6hwq7-durdraw-0.31.1-dist \
  /nix/store/3r1m3pzdxzl7ar0rmfa4sj7nvhmylf90-libansilove-1.4.4 \
  /nix/store/yh7w5wzsyi0i38kjjbl855ybp1wz5wb0-durdraw-0.31.1 \
  /nix/store/6xzpz7pvnwlxvpj4mzgjdf8bbwg5pzcq-ansilove-4.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n979mjwz0a64qrvmhfrmvs7m2kmksgmi-durdraw-0.31.1-dist \
  /nix/store/nvqwc7s6bv4gfmrjbpz9vfq6dwvdm724-durdraw-0.31.1 \
  /nix/store/lpzn3xzqwx2zpaqrvcw2ilhsni7k1w6g-libansilove-1.4.4 \
  /nix/store/lmzrr0dgnbbpnkbwn47lrmrnkcv5lg8n-ansilove-4.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzpc4kyyv1iyryrxcg1p2y14yvdxnx99-durdraw-0.31.1-dist \
  /nix/store/w3chfigsjcwi0v2zbd57gsn1vhcmd1q4-durdraw-0.31.1 \
  /nix/store/21fr75fkzpl21v3vw5989sdjc8srcxp3-ansilove-4.2.3 \
  /nix/store/fg959nnzajbgfp65030h1qg41i7kqqp8-libansilove-1.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libansilove
- ansilove
- durdraw

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libansilove
- ansilove
- durdraw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ansilove
- durdraw
- libansilove
