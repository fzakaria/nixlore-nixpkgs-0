From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.copykitten: 2.0.0 -> 2.1.0
Date: Sun, 25 Oct 2026 08:55:37 +0000
Message-ID: <578302.c6395645376@nixpkgs.nixlore.dev>
In-Reply-To: <578302@nixpkgs.nixlore.dev>
References: <578302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578302#issuecomment-6395645376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578302`
Commit: [`5e3a415f1e9ef4e07712476feda0f9299cde2d68`](https://github.com/NixOS/nixpkgs/commit/5e3a415f1e9ef4e07712476feda0f9299cde2d68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e3a415f1e9ef4e07712476feda0f9299cde2d68..pull/578302/head))
Merge: [`15e505d3163361db221ade0d556a6a6dde6d20a7`](https://github.com/NixOS/nixpkgs/commit/15e505d3163361db221ade0d556a6a6dde6d20a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177772632/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mf76ksq15jb83fnc6mi0sckxm587kg9s-python3.13-copykitten-2.1.0 \
  /nix/store/5ag2hvvaw415v62nmv7398c6k8nih7jp-python3.13-copykitten-2.1.0-dist \
  /nix/store/7qipy2fxh8nivpd7hppp4942ca4fcb12-python3.14-copykitten-2.1.0-dist \
  /nix/store/cx0nn0xhqnhdg2gab2lc7pbbg2wszqpl-python3.14-copykitten-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbii5cbkw7wy1wdvj8lqhk7zd0gw8m8r-python3.14-copykitten-2.1.0-dist \
  /nix/store/4a6i4pmki6s0kb07wkdzyf03am4ysiny-python3.13-copykitten-2.1.0-dist \
  /nix/store/9ssip6hi5jglwxf3zcw2wqx5w64x77di-python3.13-copykitten-2.1.0 \
  /nix/store/9i3rp4aslqdv60x892g72c9bzqp4p7vm-python3.14-copykitten-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/103ql79hic1rqi9fhpk88wf18zqqzk2n-python3.14-copykitten-2.1.0 \
  /nix/store/klch1pa32m5hd58lyr37hdac398mjd75-python3.13-copykitten-2.1.0-dist \
  /nix/store/8d2rd087l0r218a8vnmjqq795z8kqk6a-python3.13-copykitten-2.1.0 \
  /nix/store/zsgzhcix3zw31awxfaa2jppjgd6vpmw9-python3.14-copykitten-2.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.copykitten
- python313Packages.copykitten

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.copykitten
- python313Packages.copykitten

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.copykitten
- python314Packages.copykitten
