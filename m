From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octomon: init at 0.11.7
Date: Mon, 26 Oct 2026 15:02:39 +0000
Message-ID: <579161.c6419346614@nixpkgs.nixlore.dev>
In-Reply-To: <579161@nixpkgs.nixlore.dev>
References: <579161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579161#issuecomment-6419346614
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579161`
Commit: [`e024674661381f6b81a2d1e679e838a334216e97`](https://github.com/NixOS/nixpkgs/commit/e024674661381f6b81a2d1e679e838a334216e97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e024674661381f6b81a2d1e679e838a334216e97..pull/579161/head))
Merge: [`e42718d8d8bc4e6a6be507240eb183dfdfaf785a`](https://github.com/NixOS/nixpkgs/commit/e42718d8d8bc4e6a6be507240eb183dfdfaf785a)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/40343577513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4x5apyl5wizvv3b757iwvlamca89gcip-octomon-0.11.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hay8xibsi9lmvgqnx0mvdpz6caiz728i-octomon-0.11.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g7b90p3mny0m5igakmxir56lh06rpkb7-octomon-0.11.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- octomon

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- octomon

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- octomon
