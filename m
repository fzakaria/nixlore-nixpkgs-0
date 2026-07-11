From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ping-exporter: 1.1.4 -> 1.2.1
Date: Sat, 11 Jul 2026 15:08:49 +0000
Message-ID: <540776.c4947005267@nixpkgs.nixlore.dev>
In-Reply-To: <540776@nixpkgs.nixlore.dev>
References: <540776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540776#issuecomment-4947005267
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540776`
Commit: [`1c4212fe519fa5c57fa35cd9044125f1bfaeddf9`](https://github.com/NixOS/nixpkgs/commit/1c4212fe519fa5c57fa35cd9044125f1bfaeddf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c4212fe519fa5c57fa35cd9044125f1bfaeddf9..pull/540776/head))
Merge: [`dd5b576ffd4729a45ad05d4321f9b42cc3e0c679`](https://github.com/NixOS/nixpkgs/commit/dd5b576ffd4729a45ad05d4321f9b42cc3e0c679)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29157172315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4sm13yax6ljfr65ibdwlf6i5zfsjqwww-ping-exporter-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qix8dbvbjn6f9w7k7xm67asgkw03s9qq-ping-exporter-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s9bhj94rvd3xvw3vlp5zaqwm38b8kdcp-ping-exporter-1.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- prometheus-ping-exporter

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- prometheus-ping-exporter

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- prometheus-ping-exporter
