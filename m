From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 2.2.1 -> 2.3.1
Date: Mon, 13 Jul 2026 05:00:11 +0000
Message-ID: <538951.c4954586345@nixpkgs.nixlore.dev>
In-Reply-To: <538951@nixpkgs.nixlore.dev>
References: <538951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538951#issuecomment-4954586345
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 538951`
Commit: [`d5cb1535ebc4d4a9ad962a2ec73de15605341dbf`](https://github.com/NixOS/nixpkgs/commit/d5cb1535ebc4d4a9ad962a2ec73de15605341dbf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5cb1535ebc4d4a9ad962a2ec73de15605341dbf..pull/538951/head))
Merge: [`b067f0a90dfed2dfd2149cb5bfaa6be589481ce5`](https://github.com/NixOS/nixpkgs/commit/b067f0a90dfed2dfd2149cb5bfaa6be589481ce5)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/29225030038/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/119nla9nznc8vl85ybmh3zhpcc3vagdy-freedv-2.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4clsv80q0xgccq6f4z04i82smfxmjq99-freedv-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/a9f6asjm0z7b821hdwn5gghzn5ipk4nn-freedv-2.3.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freedv

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freedv

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- freedv
