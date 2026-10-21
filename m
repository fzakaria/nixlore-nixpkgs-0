From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-enhanced-nox: 5.2.3.10 -> 5.3.1.10
Date: Wed, 21 Oct 2026 09:54:45 +0000
Message-ID: <569941.c6313150923@nixpkgs.nixlore.dev>
In-Reply-To: <569941@nixpkgs.nixlore.dev>
References: <569941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569941#issuecomment-6313150923
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569941`
Commit: [`6fc8dacc14187421783f83634603a91bd29654b1`](https://github.com/NixOS/nixpkgs/commit/6fc8dacc14187421783f83634603a91bd29654b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fc8dacc14187421783f83634603a91bd29654b1..pull/569941/head))
Merge: [`28a7171ceb56cb96ab44f04725783d28fe118253`](https://github.com/NixOS/nixpkgs/commit/28a7171ceb56cb96ab44f04725783d28fe118253)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39578585007/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mhzcz574a2pcbsl27wr7yh6226dnwadd-qbittorrent-enhanced-nox-5.2.4.10 \
  /nix/store/jg1dfy9pag65rilfjgn30vn91swvfcsz-qbittorrent-enhanced-5.2.4.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8ymy5havkcp7fp3klhcs95zrmbkfvmi-qbittorrent-enhanced-5.2.4.10 \
  /nix/store/k7bvhqm8ywz27mfhkl6zjw3mhw4jlffb-qbittorrent-enhanced-nox-5.2.4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nx34kphx3iw42cav968d2gi6lcgamzgf-qbittorrent-enhanced-nox-5.2.4.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- qbittorrent-enhanced
- qbittorrent-enhanced-nox

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qbittorrent-enhanced
- qbittorrent-enhanced-nox

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qbittorrent-enhanced

  :white_check_mark: 1 package built:

- qbittorrent-enhanced-nox
