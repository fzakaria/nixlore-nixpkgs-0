From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subnetcalc: 2.6.6 -> 2.7.5
Date: Tue, 22 Sep 2026 04:59:55 +0000
Message-ID: <565723.c5771438231@nixpkgs.nixlore.dev>
In-Reply-To: <565723@nixpkgs.nixlore.dev>
References: <565723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565723#issuecomment-5771438231
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565723`
Commit: [`b05968103a3ba86253c38056722fe779feba292f`](https://github.com/NixOS/nixpkgs/commit/b05968103a3ba86253c38056722fe779feba292f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b05968103a3ba86253c38056722fe779feba292f..pull/565723/head))
Merge: [`0e81510e31b46f34ddd73c4d40425b7f56cbeb58`](https://github.com/NixOS/nixpkgs/commit/0e81510e31b46f34ddd73c4d40425b7f56cbeb58)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/35688789969/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/98q5b69nxvc92grxyidgwyr62qwqjlxi-subnetcalc-2.7.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kl6b1py0fj0iz84prap0p556azkq5499-subnetcalc-2.7.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nmhfbzgn55cx2vngh7m6dd7ar6b30j9z-subnetcalc-2.7.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- subnetcalc

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- subnetcalc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- subnetcalc
