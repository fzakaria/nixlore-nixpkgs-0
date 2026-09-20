From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-polaris: 10.1.7 -> 10.2.5
Date: Sun, 20 Sep 2026 05:53:02 +0000
Message-ID: <534396.c5747971991@nixpkgs.nixlore.dev>
In-Reply-To: <534396@nixpkgs.nixlore.dev>
References: <534396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534396#issuecomment-5747971991
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 534396`
Commit: [`705d6da16185f01fe8c8bf595927a26aee510a88`](https://github.com/NixOS/nixpkgs/commit/705d6da16185f01fe8c8bf595927a26aee510a88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/705d6da16185f01fe8c8bf595927a26aee510a88..pull/534396/head))
Merge: [`3ab589f559ebf2b7a78f9b138a96c6fd32c58c1f`](https://github.com/NixOS/nixpkgs/commit/3ab589f559ebf2b7a78f9b138a96c6fd32c58c1f)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/35492477649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c0kp8xg108c93r059nxacfbf46hfiwpn-kubernetes-polaris-10.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/d46gh1wb27nzvr6ir4b9x3vigiqbkxdf-kubernetes-polaris-10.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x27sxcr70ilx8jr05pmqyfmm83a2n4vk-kubernetes-polaris-10.2.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kubernetes-polaris

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kubernetes-polaris

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- kubernetes-polaris
