From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.17.7 -> 1.17.8
Date: Tue, 20 Oct 2026 05:45:07 +0000
Message-ID: <574627.c6284311647@nixpkgs.nixlore.dev>
In-Reply-To: <574627@nixpkgs.nixlore.dev>
References: <574627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574627#issuecomment-6284311647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574627`
Commit: [`1e5561c1f9d7e8467f70082770303d9682680482`](https://github.com/NixOS/nixpkgs/commit/1e5561c1f9d7e8467f70082770303d9682680482) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e5561c1f9d7e8467f70082770303d9682680482..pull/574627/head))
Merge: [`ba38bfa96d217578315e8b1ad2e3b84df7dc2d0e`](https://github.com/NixOS/nixpkgs/commit/ba38bfa96d217578315e8b1ad2e3b84df7dc2d0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39375767215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc3apyzq1ji1r7kfyiz028vdzzna7c6p-go-ethereum-1.17.8-geth \
  /nix/store/acm9m76x6x5ci4wp8n4c8wax6pq1dfb3-go-ethereum-1.17.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah3l9v5i2gx6z5w7b9plq4qj64a27r2m-go-ethereum-1.17.8-geth \
  /nix/store/ggzn4lv15j8kpzdrsviwmd3hgwmkr5nm-go-ethereum-1.17.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iarcnc36ipgww09m9g0bycdrjr2xy0cl-go-ethereum-1.17.8-geth \
  /nix/store/knxx7whjrvvh7s1na4r9kx3ayfzzxmm1-go-ethereum-1.17.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-ethereum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-ethereum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-ethereum
