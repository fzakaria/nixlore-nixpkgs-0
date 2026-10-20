From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: 2.2.3-20963 -> 2.2.4-21120
Date: Tue, 20 Oct 2026 12:33:24 +0000
Message-ID: <573521.c6290931206@nixpkgs.nixlore.dev>
In-Reply-To: <573521@nixpkgs.nixlore.dev>
References: <573521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573521#issuecomment-6290931206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573521`
Commit: [`6a0a00e946f62671c03e3d8a8f687f0dbac6ca1c`](https://github.com/NixOS/nixpkgs/commit/6a0a00e946f62671c03e3d8a8f687f0dbac6ca1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a0a00e946f62671c03e3d8a8f687f0dbac6ca1c..pull/573521/head))
Merge: [`a791e6967c9f6ac94ae32a16f12409bc41700061`](https://github.com/NixOS/nixpkgs/commit/a791e6967c9f6ac94ae32a16f12409bc41700061)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39422499194/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ygp8nmw5bbgbcdwqbhsvja20qi3r4mbl-orbstack-2.2.4-21120
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- orbstack
