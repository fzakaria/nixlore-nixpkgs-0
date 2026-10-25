From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gocardless-pro: 3.3.0 -> 3.28.0
Date: Sun, 25 Oct 2026 14:56:27 +0000
Message-ID: <522096.c6399175792@nixpkgs.nixlore.dev>
In-Reply-To: <522096@nixpkgs.nixlore.dev>
References: <522096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522096#issuecomment-6399175792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 522096`
Commit: [`4b54b5ed8736e4ac8b4daae7fe0c55383444b686`](https://github.com/NixOS/nixpkgs/commit/4b54b5ed8736e4ac8b4daae7fe0c55383444b686) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b54b5ed8736e4ac8b4daae7fe0c55383444b686..pull/522096/head))
Merge: [`f817459ce4ab2169cf308d44547f7db9fc8ad402`](https://github.com/NixOS/nixpkgs/commit/f817459ce4ab2169cf308d44547f7db9fc8ad402)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40204095551/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hv6y3g220lryywhyimidk5ypnlf058j3-python3.14-gocardless-pro-3.21.0-dist \
  /nix/store/hfzklaqnbgrd18zxmpy1c0v0qhsfvp6z-python3.13-gocardless-pro-3.21.0-dist \
  /nix/store/fjp5b2sd4a5x4h2jn3yapk6v690h3nnk-python3.13-gocardless-pro-3.21.0 \
  /nix/store/dxkbhxj01bknl2dw7lncfj5zjzkd2lq3-python3.14-gocardless-pro-3.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v8gallqmhbh1niwnb7flj80l1x0azhjf-python3.13-gocardless-pro-3.21.0-dist \
  /nix/store/2giya8ap4r525kvhqj1jcsz0pd65wqyj-python3.14-gocardless-pro-3.21.0-dist \
  /nix/store/8kmwk7vn91bfhchfcw93by2j8yyy349b-python3.13-gocardless-pro-3.21.0 \
  /nix/store/mildgd9m88msd2dghjwckrlgcwb2bwfk-python3.14-gocardless-pro-3.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkv8n1ivxq7dd53zv8iw6ffbf7cyby56-python3.14-gocardless-pro-3.21.0-dist \
  /nix/store/j36pdzilkryjg0ymgyxa2gkcfksrvl1s-python3.13-gocardless-pro-3.21.0 \
  /nix/store/4wb45fzybghrzn2rbss1jihxhsf9hk3f-python3.13-gocardless-pro-3.21.0-dist \
  /nix/store/v3hc2wav32a6krjs6w2z31hcnlly8cf5-python3.14-gocardless-pro-3.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.gocardless-pro
- python313Packages.gocardless-pro

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.gocardless-pro
- python314Packages.gocardless-pro

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.gocardless-pro
- python314Packages.gocardless-pro
