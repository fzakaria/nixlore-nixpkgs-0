From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-tenants: 3.14.0 -> 4.1.3
Date: Thu, 22 Oct 2026 05:12:00 +0000
Message-ID: <573379.c6333268629@nixpkgs.nixlore.dev>
In-Reply-To: <573379@nixpkgs.nixlore.dev>
References: <573379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573379#issuecomment-6333268629
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573379`
Commit: [`1c332ae33ac7de448bcf09742569d6461be0e642`](https://github.com/NixOS/nixpkgs/commit/1c332ae33ac7de448bcf09742569d6461be0e642) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c332ae33ac7de448bcf09742569d6461be0e642..pull/573379/head))
Merge: [`976fe21718e430bf5526b7a60cb3bac22d4329b7`](https://github.com/NixOS/nixpkgs/commit/976fe21718e430bf5526b7a60cb3bac22d4329b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39428623287/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkz4psclnplrm93wki18l1vq186brv7s-python3.14-django-tenants-4.0.0-dist \
  /nix/store/8fdmhiq797gj7m4yxblx77hzyy0m1g3w-python3.13-django-tenants-4.0.0 \
  /nix/store/2b3jpfdsk01k8zsd5rghaq41hk35ky5z-python3.14-django-tenants-4.0.0 \
  /nix/store/28n00y86pa6flvpk5fqz0lnscz6147gw-python3.13-django-tenants-4.0.0-dist \
  /nix/store/jlqwd8i4hkvrj75sg7si5s4qw4mnpaz3-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xp2cx537cfw1wh691rgwkygiisbnvrwk-python3.14-django-tenants-4.0.0 \
  /nix/store/h9w6kylz8lp80n2p59qxgiyzgwwcvv89-python3.13-django-tenants-4.0.0 \
  /nix/store/sfrlw50w532zpbchjrbv797kl2r0db7x-python3.14-django-tenants-4.0.0-dist \
  /nix/store/ywca6l770y1qswlwgqaj05bxbj2njj2d-authentik-2026.5.6 \
  /nix/store/ac54j3wqagab4vgl8g7qmpr4h49p4jj9-python3.13-django-tenants-4.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/anqlr046ndmsgxr2a271wccg8bwpyz94-python3.13-django-tenants-4.0.0 \
  /nix/store/fdcfnjhvr44bvym4d5v2pxkfa8ix5v8c-python3.14-django-tenants-4.0.0 \
  /nix/store/jmli0mmyya6zcy5k18g7z1vi88xpyfhl-python3.13-django-tenants-4.0.0-dist \
  /nix/store/zwkd6hf9cas0qfjybl4fnjc962qgh9c9-python3.14-django-tenants-4.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-tenants
- python313Packages.django-tenants
- authentik

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.django-tenants
- python314Packages.django-tenants
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-tenants
- python314Packages.django-tenants
