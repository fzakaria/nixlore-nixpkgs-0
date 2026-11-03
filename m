From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: 34.9.0 -> 34.9.2
Date: Tue, 03 Nov 2026 09:18:05 +0000
Message-ID: <581543.c6599805104@nixpkgs.nixlore.dev>
In-Reply-To: <581543@nixpkgs.nixlore.dev>
References: <581543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581543#issuecomment-6599805104
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581543`
Commit: [`bbbadc8d2bc8ab3b89914877a40273d2df486f5e`](https://github.com/NixOS/nixpkgs/commit/bbbadc8d2bc8ab3b89914877a40273d2df486f5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbbadc8d2bc8ab3b89914877a40273d2df486f5e..pull/581543/head))
Merge: [`179ff80901d39d273fe00697f899b9a00f22a7f3`](https://github.com/NixOS/nixpkgs/commit/179ff80901d39d273fe00697f899b9a00f22a7f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41608188883/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4i5g7dqbba4iqrm6yjqygi0fk0w0ljih-Iosevka-bin-34.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfykm4046510xpp2bv9j8xdgxvnb8dd5-Iosevka-bin-34.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/345nv7w98jjq5rrirq3k6zdds5lp7v9q-Iosevka-bin-34.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iosevka-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iosevka-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iosevka-bin
