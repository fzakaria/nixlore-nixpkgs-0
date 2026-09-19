From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sift: 0.9.0 -> 0.9.2
Date: Sat, 19 Sep 2026 17:42:04 +0000
Message-ID: <564992.c5744017881@nixpkgs.nixlore.dev>
In-Reply-To: <564992@nixpkgs.nixlore.dev>
References: <564992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564992#issuecomment-5744017881
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 564992`
Commit: [`5fa5ecba218e5e2ab5c01669e1e2be8baea8e3bc`](https://github.com/NixOS/nixpkgs/commit/5fa5ecba218e5e2ab5c01669e1e2be8baea8e3bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fa5ecba218e5e2ab5c01669e1e2be8baea8e3bc..pull/564992/head))
Merge: [`df9d07685c032f65ea65ea8467ef1e81f75478ed`](https://github.com/NixOS/nixpkgs/commit/df9d07685c032f65ea65ea8467ef1e81f75478ed)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/35458605233/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7fgj1d9ws2d9kz1v2a9pq3s5jp7mj20v-sift-0.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j0mh5byb1g18q58kylkh5zvnynm70hid-sift-0.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i3zb41mnc72w3a0a7rg8y3p97jii7afq-sift-0.9.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sift

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sift

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sift
