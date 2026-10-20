From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sendspin: 7.6.0 -> 8.0.0
Date: Tue, 20 Oct 2026 11:55:12 +0000
Message-ID: <573801.c6290264849@nixpkgs.nixlore.dev>
In-Reply-To: <573801@nixpkgs.nixlore.dev>
References: <573801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573801#issuecomment-6290264849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573801`
Commit: [`f2068158d856b4f96d9586944946c3fea06fdbeb`](https://github.com/NixOS/nixpkgs/commit/f2068158d856b4f96d9586944946c3fea06fdbeb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2068158d856b4f96d9586944946c3fea06fdbeb..pull/573801/head))
Merge: [`33e7d09d6206a70a35b2f5222476a11862c962ce`](https://github.com/NixOS/nixpkgs/commit/33e7d09d6206a70a35b2f5222476a11862c962ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39417898426/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0b044gal2wqkn2d470ng0lvjzhd7ibmn-python3.14-sendspin-8.0.0 \
  /nix/store/s450v1bqi4s29ihqaq4ydq1wzpgmqgfi-python3.14-sendspin-8.0.0-dist \
  /nix/store/d1cspcv68c0ajxmn7kqpr9zmxjp05cfy-python3.13-sendspin-8.0.0-dist \
  /nix/store/i67zcqhycbkrfbyiypip05rwhpwh20ap-python3.13-sendspin-8.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2h1g3wmhjfajmqhnhhk190cn7v2gqly9-python3.14-sendspin-8.0.0-dist \
  /nix/store/h2c6izyj51xhrwh5830ci8xraw72srnc-python3.13-sendspin-8.0.0-dist \
  /nix/store/a80c1pv3hg6rpd9s5hx9apxzpmk2rj8w-python3.14-sendspin-8.0.0 \
  /nix/store/qkjvxngf8ph1a88finq6hcgrnfz5dxyz-python3.13-sendspin-8.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sendspin
- python313Packages.sendspin

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sendspin
- python313Packages.sendspin

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
