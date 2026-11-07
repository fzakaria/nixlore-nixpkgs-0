From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-plz: 0.4.1 -> 0.4.3
Date: Sat, 07 Nov 2026 09:08:26 +0000
Message-ID: <584078.c6704873217@nixpkgs.nixlore.dev>
In-Reply-To: <584078@nixpkgs.nixlore.dev>
References: <584078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584078#issuecomment-6704873217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584078`
Commit: [`d1e6e56fd32f070378105ac2adebff6514cb5a3d`](https://github.com/NixOS/nixpkgs/commit/d1e6e56fd32f070378105ac2adebff6514cb5a3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1e6e56fd32f070378105ac2adebff6514cb5a3d..pull/584078/head))
Merge: [`efd0da3f840e7895809fd71a2c4943b92cd059ca`](https://github.com/NixOS/nixpkgs/commit/efd0da3f840e7895809fd71a2c4943b92cd059ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357025869/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lf8ch8rgbf19ak30i2azr98kc04n39q9-release-plz-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qjg3g4mibvs6i6g70kfskky9z1g7q9n-release-plz-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/178xc6s8js1bf8srkwb4qzvg6rqqidg6-release-plz-0.4.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- release-plz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- release-plz

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- release-plz
