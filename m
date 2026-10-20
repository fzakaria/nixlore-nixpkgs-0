From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.ppsspp: 0-unstable-2026-09-22 -> 0-unstable-2026-10-14
Date: Tue, 20 Oct 2026 08:10:14 +0000
Message-ID: <574100.c6286492492@nixpkgs.nixlore.dev>
In-Reply-To: <574100@nixpkgs.nixlore.dev>
References: <574100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574100#issuecomment-6286492492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574100`
Commit: [`075f94ad1e5cb2cdb1dd29272da9e7962021fefd`](https://github.com/NixOS/nixpkgs/commit/075f94ad1e5cb2cdb1dd29272da9e7962021fefd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/075f94ad1e5cb2cdb1dd29272da9e7962021fefd..pull/574100/head))
Merge: [`e7ad8281051a1935f3fee8b2756c39715cff9438`](https://github.com/NixOS/nixpkgs/commit/e7ad8281051a1935f3fee8b2756c39715cff9438)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39386603242/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cm282v0jvp5mdaiv7nbnp1axa9d1g6cd-retroarch-with-cores-1.22.2 \
  /nix/store/8dgp8xvqjl6hslvy6xk87wwy1r0klln7-libretro-ppsspp-0-unstable-2026-10-14 \
  /nix/store/7bcbrf71bp9y42pn5qni15mpwr7a8nsy-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.ppsspp
- retroarch-free
- retroarch-full

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
