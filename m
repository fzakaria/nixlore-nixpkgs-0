From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 3.9.0 -> 3.10.0
Date: Tue, 30 Jun 2026 14:07:22 +0000
Message-ID: <537066.c4844356427@nixpkgs.nixlore.dev>
In-Reply-To: <537066@nixpkgs.nixlore.dev>
References: <537066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537066#issuecomment-4844356427
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 537066`
Commit: [`4694d1c24a6561c40175dabd68f990ce1f5dcfa5`](https://github.com/NixOS/nixpkgs/commit/4694d1c24a6561c40175dabd68f990ce1f5dcfa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4694d1c24a6561c40175dabd68f990ce1f5dcfa5..pull/537066/head))
Merge: [`e67c4a6a7804643bed4d2895bb0335b1acb7928f`](https://github.com/NixOS/nixpkgs/commit/e67c4a6a7804643bed4d2895bb0335b1acb7928f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/28449558595/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ixxr88485vawbkj2810iclglg6q9crvn-nuclei-3.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ijv62hjh0l2wc7vfpq1a2xc3myvz1qbx-nuclei-3.10.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5dv00i08mafb5j548qyr49byk9j93zfw-nuclei-3.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5q1yjdbsn8wxxzfb28sxjnyc2ljmzb04-nuclei-3.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nuclei
