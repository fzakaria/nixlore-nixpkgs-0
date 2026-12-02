From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.2.2 -> 2.2.3
Date: Wed, 02 Dec 2026 01:02:35 +0000
Message-ID: <596321.c7331247970@nixpkgs.nixlore.dev>
In-Reply-To: <596321@nixpkgs.nixlore.dev>
References: <596321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596321#issuecomment-7331247970
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596321`
Commit: [`f56d40a1d5dd295ea8dc62214d0829d903973ea9`](https://github.com/NixOS/nixpkgs/commit/f56d40a1d5dd295ea8dc62214d0829d903973ea9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f56d40a1d5dd295ea8dc62214d0829d903973ea9..pull/596321/head))
Merge: [`3733d168e5dacd2e31ba8b5babc71cd2ff9cab04`](https://github.com/NixOS/nixpkgs/commit/3733d168e5dacd2e31ba8b5babc71cd2ff9cab04)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/46775054090/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rvpjyfqw9kii7q8nlh46w8g6scvgpky9-fscan-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/aw70vag9kdl5bpabpgr7kksfiv33x8sc-fscan-2.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/201l0ayrjsl9w5qp3mlxvbg9qfjihazd-fscan-2.2.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fscan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fscan
