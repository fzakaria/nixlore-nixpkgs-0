From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.stella: 0-unstable-2026-09-25 -> 0-unstable-2026-10-24
Date: Tue, 20 Oct 2026 13:46:52 +0000
Message-ID: <573458.c6292362035@nixpkgs.nixlore.dev>
In-Reply-To: <573458@nixpkgs.nixlore.dev>
References: <573458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573458#issuecomment-6292362035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573458`
Commit: [`5ceba25ff392fa9dad2cc9dc7420fd6c7e7ecd39`](https://github.com/NixOS/nixpkgs/commit/5ceba25ff392fa9dad2cc9dc7420fd6c7e7ecd39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ceba25ff392fa9dad2cc9dc7420fd6c7e7ecd39..pull/573458/head))
Merge: [`b21a01b90ae1aa33ed6701a9b2a87da284185a88`](https://github.com/NixOS/nixpkgs/commit/b21a01b90ae1aa33ed6701a9b2a87da284185a88)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39424543094/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7kdfpqi5vzjdzzv7bfic38v025y4kb2-retroarch-with-cores-1.22.2 \
  /nix/store/pj1wywz94lnnj32qn2ga3fljgfk7sx8x-libretro-stella-0-unstable-2026-10-12 \
  /nix/store/xy4vk9f5py7454j3wn687a4w5kdad1q2-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/np4v0j2z8w18fp7hmy39b7469n4a1qhx-retroarch-with-cores-1.22.2 \
  /nix/store/agxdn4sqdgjyikxjxi8041f68nxlc472-libretro-stella-0-unstable-2026-10-12 \
  /nix/store/7bw161pbsi6v1jmibkk34zgx80l28dar-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-full
- retroarch-free

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
