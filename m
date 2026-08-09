From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gloox: fixed darwin
Date: Sun, 09 Aug 2026 20:03:33 +0000
Message-ID: <520703.c5233588852@nixpkgs.nixlore.dev>
In-Reply-To: <520703@nixpkgs.nixlore.dev>
References: <520703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520703#issuecomment-5233588852
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 520703`
Commit: [`6f7e99c5aef7ad6919f9a61bb112320244119327`](https://github.com/NixOS/nixpkgs/commit/6f7e99c5aef7ad6919f9a61bb112320244119327) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f7e99c5aef7ad6919f9a61bb112320244119327..pull/520703/head))
Merge: [`56465ef4c2d77ae235bee235f749889605a9d675`](https://github.com/NixOS/nixpkgs/commit/56465ef4c2d77ae235bee235f749889605a9d675)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31332212779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7qqdgbcy37rq4wq5i264dfwfzxhqljnm-gloox-1.0.28 \
  /nix/store/d4l03pc5pjy45x2kab2103aj2wjxdw4c-0ad-0.28.0 \
  /nix/store/5ggbcxcfw9z9j0gjfc01f70l44dl889d-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7maxlb78d9lack69hk44plhhkaqvqc29-config-nix-unit \
  /nix/store/5h0g28zdhvg31b0mzj6wdmfq1bpaa9fb-0ad-0.28.0 \
  /nix/store/nnw4ixxjwz2c567dg7hqniw5w0g1nh4l-gloox-1.0.28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/116fifrdas6x6llrgmipl9acmdz8c7bv-gloox-1.0.28
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- gloox
- tests.config-nix-unit
- zeroad-unwrapped

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- gloox
- tests.config-nix-unit
- zeroad-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- tests.config-nix-unit
:white_check_mark: 1 package built:

- gloox
