From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib.inactive-windows-transparency: 1.11 -> 1.12
Date: Tue, 03 Nov 2026 11:13:45 +0000
Message-ID: <581171.c6602330071@nixpkgs.nixlore.dev>
In-Reply-To: <581171@nixpkgs.nixlore.dev>
References: <581171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581171#issuecomment-6602330071
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581171`
Commit: [`c55f6fe23418d8d965983772c2117aff4021e8f6`](https://github.com/NixOS/nixpkgs/commit/c55f6fe23418d8d965983772c2117aff4021e8f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c55f6fe23418d8d965983772c2117aff4021e8f6..pull/581171/head))
Merge: [`700513b4aabb49365b0a7d62265b29bbcfd60fec`](https://github.com/NixOS/nixpkgs/commit/700513b4aabb49365b0a7d62265b29bbcfd60fec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41622268848/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdva6yg4lpzzcl9j61max1fqs3djrvyj-sway-inactive-windows-transparency-1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d65alv0in75ry999zc27rl1pkyxycn34-sway-inactive-windows-transparency-1.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi7kpkq7217wd3kzyqgsijyibq9f4bp4-sway-inactive-windows-transparency-1.12
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sway-contrib.grimshot

  :white_check_mark: 1 package built:

- sway-contrib.inactive-windows-transparency

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sway-contrib.grimshot

  :white_check_mark: 1 package built:

- sway-contrib.inactive-windows-transparency

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sway-contrib.inactive-windows-transparency
