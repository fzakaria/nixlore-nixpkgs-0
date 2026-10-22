From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiiuse: 0.15.7 -> 0.16.0
Date: Thu, 22 Oct 2026 06:02:16 +0000
Message-ID: <572714.c6333942298@nixpkgs.nixlore.dev>
In-Reply-To: <572714@nixpkgs.nixlore.dev>
References: <572714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572714#issuecomment-6333942298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572714`
Commit: [`4317ef54aa77310f741946497d3c48be9659280d`](https://github.com/NixOS/nixpkgs/commit/4317ef54aa77310f741946497d3c48be9659280d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4317ef54aa77310f741946497d3c48be9659280d..pull/572714/head))
Merge: [`b91363b6df229b4b7c3ed21edc018cfe704eea4d`](https://github.com/NixOS/nixpkgs/commit/b91363b6df229b4b7c3ed21edc018cfe704eea4d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39453844991/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f6921rqjif864fzbyxg3qx5n2mxnx8rj-supertuxkart-1.5 \
  /nix/store/c5y76bbv9xyla32c38nllka0x3dvjkz7-wiiuse-0.16.0-lib \
  /nix/store/dn1am5in1ckz9dwd88q60f8zy0d0ywkj-wiiuse-0.16.0-doc \
  /nix/store/nr8mwinrfdvv60w06an3spxgqxxixr93-wiiuse-0.16.0-dev \
  /nix/store/x3narfdc24z7y4f98f0vf45gchx5awij-wiiuse-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2qrkfqq4mbjrjvdr2ngirzdlnziam6z-wiiuse-0.16.0-doc \
  /nix/store/g3wq7bs7crw37006imj2m4bpiwmk5950-wiiuse-0.16.0-lib \
  /nix/store/qsk4fngiab2a1kvv91q9awsdx8kg109x-wiiuse-0.16.0-dev \
  /nix/store/6bh0hjmws8s7cm31jrga2qygpw8dpbaq-supertuxkart-1.5 \
  /nix/store/vddw4vb2dswfipq060iigs6zvjp1b2vy-wiiuse-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3v426468hy5p1fjf928hslpmwzvd6q1w-wiiuse-0.16.0-doc \
  /nix/store/yp008qb1ssq6pxda312y7ji7rb11fnrg-supertuxkart-1.5 \
  /nix/store/1h8dymgrpgfcnl4a1ydkzlwrfp1134a7-wiiuse-0.16.0-dev \
  /nix/store/nry9h4dimnbvhl3yd5m3nynlrcw5ns4w-wiiuse-0.16.0-lib \
  /nix/store/lbfilvmxhmdsg8zsn0935byvy8vpn7xn-wiiuse-0.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wiiuse
- supertuxkart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- wiiuse
- supertuxkart

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- supertuxkart
- wiiuse
