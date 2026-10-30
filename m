From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fresh-editor: 0.5.3 -> 0.5.4
Date: Fri, 30 Oct 2026 19:38:27 +0000
Message-ID: <577474.c6531920734@nixpkgs.nixlore.dev>
In-Reply-To: <577474@nixpkgs.nixlore.dev>
References: <577474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577474#issuecomment-6531920734
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 577474`
Commit: [`300a16723e551c4bf7893a747d2a19245853eb62`](https://github.com/NixOS/nixpkgs/commit/300a16723e551c4bf7893a747d2a19245853eb62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/300a16723e551c4bf7893a747d2a19245853eb62..pull/577474/head))
Merge: [`375494cd7830205a85084bc29cc847d1c2476e1e`](https://github.com/NixOS/nixpkgs/commit/375494cd7830205a85084bc29cc847d1c2476e1e)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/41114042686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/nbv99pd4cz1i6r7wldw0igdxjv27j9hi-fresh-0.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/g3lvxda3m3dhk3c62sd9zy5cxfs61vkc-fresh-0.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/i3r1h8xfk012k03vkfgs1zcfshvs50vh-fresh-0.5.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fresh-editor
