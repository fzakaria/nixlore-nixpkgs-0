From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: 1.28.0 -> 1.28.1
Date: Sun, 22 Nov 2026 00:03:35 +0000
Message-ID: <591036.c7071284418@nixpkgs.nixlore.dev>
In-Reply-To: <591036@nixpkgs.nixlore.dev>
References: <591036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591036#issuecomment-7071284418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591036`
Commit: [`c8a2138f618f0a59bf31305b03653158023957af`](https://github.com/NixOS/nixpkgs/commit/c8a2138f618f0a59bf31305b03653158023957af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8a2138f618f0a59bf31305b03653158023957af..pull/591036/head))
Merge: [`7c0f72e310b719f1b41d498d75118545143d3090`](https://github.com/NixOS/nixpkgs/commit/7c0f72e310b719f1b41d498d75118545143d3090)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44963401564/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkr6cas3si3061xbf7p1g4rh938hlzbh-esphome-device-builder-1.28.1 \
  /nix/store/ywzj5rlj9b7dl993yb8csgg531jwil34-esphome-device-builder-1.28.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/am0j2q3jvb6k6kf9zcdkiyssfvjdrkn2-esphome-device-builder-1.28.1 \
  /nix/store/wbsd1y0cwjbadkyylzyv3vbf9vri1ig1-esphome-device-builder-1.28.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f8ajywdqvadvs77xryprn6brsign7z4c-esphome-device-builder-1.28.1-dist \
  /nix/store/kr2kz3j6i6pxam529z5l3pqyjwnd6c2j-esphome-device-builder-1.28.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- esphome-device-builder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- esphome-device-builder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- esphome-device-builder
