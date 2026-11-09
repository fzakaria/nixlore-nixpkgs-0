From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.9.1 -> 1.12.0; fix build
Date: Mon, 09 Nov 2026 13:46:56 +0000
Message-ID: <585288.c6741622335@nixpkgs.nixlore.dev>
In-Reply-To: <585288@nixpkgs.nixlore.dev>
References: <585288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585288#issuecomment-6741622335
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 585288`
Commit: [`e199cff0e4aa051ff88a7c8e16aa3a2eb94fd3ca`](https://github.com/NixOS/nixpkgs/commit/e199cff0e4aa051ff88a7c8e16aa3a2eb94fd3ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e199cff0e4aa051ff88a7c8e16aa3a2eb94fd3ca..pull/585288/head))
Merge: [`8380d647da714b0cd0a53f6e78e6963f344dd868`](https://github.com/NixOS/nixpkgs/commit/8380d647da714b0cd0a53f6e78e6963f344dd868)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/42626723036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2mrivshfqkblich6mlg58hqfxd59a7za-mystmd-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c53in6cfv54xx83jzf02kbwvf461rjrc-mystmd-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/azhqsdiv6pwvr53haczmjzqhmxw2g1in-mystmd-1.12.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mystmd

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mystmd
