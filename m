From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transfer-sh: 1.6.1 -> 1.7.0
Date: Sun, 29 Nov 2026 01:18:57 +0000
Message-ID: <594589.c7248702398@nixpkgs.nixlore.dev>
In-Reply-To: <594589@nixpkgs.nixlore.dev>
References: <594589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594589#issuecomment-7248702398
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594589`
Commit: [`ab3ab113a4de514d17b77eafca46570753e6e341`](https://github.com/NixOS/nixpkgs/commit/ab3ab113a4de514d17b77eafca46570753e6e341) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab3ab113a4de514d17b77eafca46570753e6e341..pull/594589/head))
Merge: [`fc6a1fe6f4ed0e79c1483b16b850d95cac62e0ab`](https://github.com/NixOS/nixpkgs/commit/fc6a1fe6f4ed0e79c1483b16b850d95cac62e0ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46209293450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilypm07kq95qvvkhjxz0hci2nylb7s9f-transfer-sh-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmi45akza2yjx6xfvv01bbgsz33c5295-transfer-sh-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/359jb46mmrhs579gxqnqd6cfksn2z4hg-transfer-sh-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- transfer-sh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- transfer-sh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- transfer-sh
