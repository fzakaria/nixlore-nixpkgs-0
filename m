From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrutiny-collector: 0.9.5 -> 0.10.0
Date: Thu, 12 Nov 2026 19:55:17 +0000
Message-ID: <586958.c6834363076@nixpkgs.nixlore.dev>
In-Reply-To: <586958@nixpkgs.nixlore.dev>
References: <586958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586958#issuecomment-6834363076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586958`
Commit: [`0ddcc34e9adf3a42e1da4eda06bb6357382b0685`](https://github.com/NixOS/nixpkgs/commit/0ddcc34e9adf3a42e1da4eda06bb6357382b0685) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ddcc34e9adf3a42e1da4eda06bb6357382b0685..pull/586958/head))
Merge: [`5fed68ec57b956fb924c6d7059a6b28dfd06eab2`](https://github.com/NixOS/nixpkgs/commit/5fed68ec57b956fb924c6d7059a6b28dfd06eab2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43271125265/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlp685a2v3b7pkxgjz06pzxybjd20ydq-scrutiny-collector-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q42fxzb654p8ix00q1wq4j53b2q6kfj1-scrutiny-collector-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kmijrhwd97mh9nxl03pidy2dhzribipp-scrutiny-collector-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scrutiny-collector

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scrutiny-collector

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- scrutiny-collector
