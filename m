From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamdeck: 0.9.8 -> 0.10.0
Date: Fri, 23 Oct 2026 03:53:46 +0000
Message-ID: <558188.c6356969674@nixpkgs.nixlore.dev>
In-Reply-To: <558188@nixpkgs.nixlore.dev>
References: <558188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558188#issuecomment-6356969674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558188`
Commit: [`d98e59a6d522076fd4c762f9a7b3329529b720c6`](https://github.com/NixOS/nixpkgs/commit/d98e59a6d522076fd4c762f9a7b3329529b720c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d98e59a6d522076fd4c762f9a7b3329529b720c6..pull/558188/head))
Merge: [`f1b52a6fdc722f9a2a8a5f86c95c19f8b032c131`](https://github.com/NixOS/nixpkgs/commit/f1b52a6fdc722f9a2a8a5f86c95c19f8b032c131)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39896747822/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2my9xd3p0y99q2wqwjk1n0qs6dagafz1-python3.13-streamdeck-0.10.0-dist \
  /nix/store/dz1cjsc4agqjf9a63z2vb2hy521z8hb6-python3.14-streamdeck-0.10.0 \
  /nix/store/k4w3mh2qdbjra068amdccwy3i0jpvgzd-python3.14-streamdeck-0.10.0-dist \
  /nix/store/m24zl6n3skhml0q1jfh5xyyqxnggfr7b-python3.13-streamdeck-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wc6kkmwrmaxsjwi4x91niqndpsdxj59x-python3.14-streamdeck-0.10.0 \
  /nix/store/z3ykgyjzx6h4ksfp7iwc69j4ydsgpfh0-python3.13-streamdeck-0.10.0-dist \
  /nix/store/hj6hapani4kdniidqxbahv4d9gp7gxb9-python3.14-streamdeck-0.10.0-dist \
  /nix/store/ik408g2cwnwrrz04d1afskb9rvbhy3b3-python3.13-streamdeck-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlrpizvfiyy15qn5rl2fm1mgfr1anym1-python3.13-streamdeck-0.10.0 \
  /nix/store/yym9an10za7jbj2nm5kcqsy7x7dxzxb1-python3.13-streamdeck-0.10.0-dist \
  /nix/store/xbn132av4kz7239nalmfdb9kyhcwf7zs-python3.14-streamdeck-0.10.0-dist \
  /nix/store/n4si1mvaq7fqx61arn1gmnfra6r6xhp0-python3.14-streamdeck-0.10.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- streamdeck-ui

  :white_check_mark: 2 packages built:

- python313Packages.streamdeck
- python314Packages.streamdeck

---
### `aarch64-linux`

  :x: 1 package failed to build:

- streamdeck-ui

  :white_check_mark: 2 packages built:

- python314Packages.streamdeck
- python313Packages.streamdeck

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.streamdeck
- python314Packages.streamdeck
