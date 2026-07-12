From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live-server: 0.11.0 -> 0.11.1
Date: Sun, 12 Jul 2026 14:20:40 +0000
Message-ID: <540951.c4951510893@nixpkgs.nixlore.dev>
In-Reply-To: <540951@nixpkgs.nixlore.dev>
References: <540951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540951#issuecomment-4951510893
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540951`
Commit: [`70b477c88a315fb44f171811167b772a0e1313c7`](https://github.com/NixOS/nixpkgs/commit/70b477c88a315fb44f171811167b772a0e1313c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70b477c88a315fb44f171811167b772a0e1313c7..pull/540951/head))
Merge: [`19514f65a8723cf6c7790b5e426ac8904b748490`](https://github.com/NixOS/nixpkgs/commit/19514f65a8723cf6c7790b5e426ac8904b748490)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29195724534/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/idw0bfdzpx9mi6imhrc3hziwxwdkbqc6-devmode \
  /nix/store/6d2rrq2alr4gr7rw2lig2z8gmpnpax80-live-server-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rhjcm5si1pmdzbjd4cim1kv8xw9q0gs7-devmode \
  /nix/store/p1lhq2ddkrks9959fpsf764sa344brgg-live-server-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4yp74ynilbgdqbpjn89x7mq3fbka252p-live-server-0.11.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- devmode
- live-server

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- devmode
- live-server

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- devmode
:white_check_mark: 1 package built:

- live-server
