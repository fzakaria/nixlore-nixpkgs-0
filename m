From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osxphotos: 0.76.1 -> 0.77.0
Date: Thu, 22 Oct 2026 10:42:24 +0000
Message-ID: <565916.c6338796529@nixpkgs.nixlore.dev>
In-Reply-To: <565916@nixpkgs.nixlore.dev>
References: <565916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565916#issuecomment-6338796529
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565916`
Commit: [`e8784f782d470ed7072aa1d20048242ff1026086`](https://github.com/NixOS/nixpkgs/commit/e8784f782d470ed7072aa1d20048242ff1026086) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8784f782d470ed7072aa1d20048242ff1026086..pull/565916/head))
Merge: [`7e864f33be2f947f43c2524170a289611d9ecfed`](https://github.com/NixOS/nixpkgs/commit/7e864f33be2f947f43c2524170a289611d9ecfed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39748555038/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vlsq0vzdz89zypq1xcr1nsgd3pvgnil5-python3.14-osxphotos-0.77.0-dist \
  /nix/store/n0adjfjy3py24jfgcpkjv0x2ww1drnv3-python3.13-osxphotos-0.77.0 \
  /nix/store/7nisjlycq0jbjnbjwbqakq5x29rsb4n3-python3.13-osxphotos-0.77.0-dist \
  /nix/store/sa99rkg6vr9bbmbirl1xm2zhawnbk1c0-python3.14-osxphotos-0.77.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vcjdzj7q47f9f07c44wrlwkg4i9f0whd-python3.13-osxphotos-0.77.0-dist \
  /nix/store/cj5gb7k2j0as00ahcj7dpj335x4xfbk3-python3.14-osxphotos-0.77.0-dist \
  /nix/store/hgb2jk37k0gww0mhvqxnh7jj2c1nl0mk-python3.13-osxphotos-0.77.0 \
  /nix/store/nvkq3h03r5rc463cnm96yss49kmrfaw6-python3.14-osxphotos-0.77.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.osxphotos
- python314Packages.osxphotos

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.osxphotos
- python313Packages.osxphotos

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
