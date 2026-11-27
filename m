From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkid: 3.1.0 -> 3.2.0
Date: Fri, 27 Nov 2026 11:54:41 +0000
Message-ID: <594057.c7217616894@nixpkgs.nixlore.dev>
In-Reply-To: <594057@nixpkgs.nixlore.dev>
References: <594057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594057#issuecomment-7217616894
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594057`
Commit: [`a856aca1ba4232cc6d3163de96fd349d071d2854`](https://github.com/NixOS/nixpkgs/commit/a856aca1ba4232cc6d3163de96fd349d071d2854) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a856aca1ba4232cc6d3163de96fd349d071d2854..pull/594057/head))
Merge: [`1b9c2fb0cc3946570af950b1a5c0227a03e1fe82`](https://github.com/NixOS/nixpkgs/commit/1b9c2fb0cc3946570af950b1a5c0227a03e1fe82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45993647074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ra317pibfc9vnqqxz9pg2nz0jm02b230-apkid-3.2.0-dist \
  /nix/store/n8jbsvl6474lh6fnvk6a2x5vsx4n4i47-apkid-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmpf8jkdv1f6z7lydi4pzr2ghdldky11-apkid-3.2.0-dist \
  /nix/store/qclgsa90ipv27n930ngmix66p3sxghnq-apkid-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cc66vxdzbadb5gfq018hq0y9d6k9d4x4-apkid-3.2.0 \
  /nix/store/79bpgznqirfr5zshr3f72s5bzjrwzpqk-apkid-3.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apkid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apkid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apkid
