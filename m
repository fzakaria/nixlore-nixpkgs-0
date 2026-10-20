From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Tue, 20 Oct 2026 00:46:11 +0000
Message-ID: <444436.c6280644494@nixpkgs.nixlore.dev>
In-Reply-To: <444436@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#issuecomment-6280644494
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 444436`
Commit: [`3d80823ce58958e7fc77245873c0023ced295290`](https://github.com/NixOS/nixpkgs/commit/3d80823ce58958e7fc77245873c0023ced295290) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d80823ce58958e7fc77245873c0023ced295290..pull/444436/head))
Merge: [`4768ecd763c798a6e7dc7a7a0d0c8d14b5b243ad`](https://github.com/NixOS/nixpkgs/commit/4768ecd763c798a6e7dc7a7a0d0c8d14b5b243ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39349125974/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3q11pgkj83zzd072wf8pg3h9nqlxfl1-cdvd-0-unstable-2026-09-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rm31688m3m5a8ndg5hgfb46azna8n3i6-cdvd-0-unstable-2026-09-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fci1ds3v3w4idslg95cqzfb0rc496ddk-cdvd-0-unstable-2026-09-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdvd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdvd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdvd
