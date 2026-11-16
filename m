From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 3.7.9 -> 3.7.10
Date: Mon, 16 Nov 2026 23:21:24 +0000
Message-ID: <588869.c6932383022@nixpkgs.nixlore.dev>
In-Reply-To: <588869@nixpkgs.nixlore.dev>
References: <588869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588869#issuecomment-6932383022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588869`
Commit: [`9b43cd06d0142cb111c5636e2da9e0bb0aefae46`](https://github.com/NixOS/nixpkgs/commit/9b43cd06d0142cb111c5636e2da9e0bb0aefae46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b43cd06d0142cb111c5636e2da9e0bb0aefae46..pull/588869/head))
Merge: [`6693d064a03f78a37371e25d4feacbd0774f7f02`](https://github.com/NixOS/nixpkgs/commit/6693d064a03f78a37371e25d4feacbd0774f7f02)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43975785338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml031b3cr0zhz8w95lzp8gwqs3kmcj1p-grafana-loki-3.7.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cq3gdj5ywjxikgqmk783wd1ym8pizlg7-grafana-loki-3.7.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfb9xskihq8f7rw69ml2cn8z1bf7vmmz-grafana-loki-3.7.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafana-loki

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafana-loki

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-loki
