From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.1.3 -> 2.2.0
Date: Fri, 10 Jul 2026 13:32:33 +0000
Message-ID: <540236.c4935862775@nixpkgs.nixlore.dev>
In-Reply-To: <540236@nixpkgs.nixlore.dev>
References: <540236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540236#issuecomment-4935862775
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540236`
Commit: [`c9873027f846fb52261a414951f0bf7d149fdfc7`](https://github.com/NixOS/nixpkgs/commit/c9873027f846fb52261a414951f0bf7d149fdfc7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9873027f846fb52261a414951f0bf7d149fdfc7..pull/540236/head))
Merge: [`1c48f9f7221c9a3aef22912471ae83607e7da108`](https://github.com/NixOS/nixpkgs/commit/1c48f9f7221c9a3aef22912471ae83607e7da108)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29096158699/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/dhpm47z3hnx0h3wl082wz1ykvb34cc1x-fscan-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/9qa1nkpi9czc07pl5wr6icsz7yxn2n19-fscan-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vp640fm30pj02pd9ab1bhdd7702vq1zn-fscan-2.2.0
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fscan
