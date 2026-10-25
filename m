From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limnoria: 2026.5.8 -> 2026.12.4
Date: Sun, 25 Oct 2026 15:09:23 +0000
Message-ID: <520584.c6399315655@nixpkgs.nixlore.dev>
In-Reply-To: <520584@nixpkgs.nixlore.dev>
References: <520584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520584#issuecomment-6399315655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 520584`
Commit: [`f0fc9aa5878c7e8b32ea5359d892d9b0bb8dd92d`](https://github.com/NixOS/nixpkgs/commit/f0fc9aa5878c7e8b32ea5359d892d9b0bb8dd92d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0fc9aa5878c7e8b32ea5359d892d9b0bb8dd92d..pull/520584/head))
Merge: [`bef9462cdcae3f31859a1da9d9c2e6a122360ab6`](https://github.com/NixOS/nixpkgs/commit/bef9462cdcae3f31859a1da9d9c2e6a122360ab6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40204785587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jy326qwjgdwdr1vk3c0dzcy2h36kkwyg-python3.13-limnoria-2026.10.4-dist \
  /nix/store/zqbwp0g3x8grqinqh5rh3kl2n2a877nj-python3.14-limnoria-2026.10.4 \
  /nix/store/f3qxh5jcpnf1j3gpp5zgvapk1vdalzih-python3.14-limnoria-2026.10.4-dist \
  /nix/store/gyx2q87pk629mwvdr63p21hrv6ysaf6c-python3.13-limnoria-2026.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rz92rqkji4ky9izr4fdlg31ylyr38awh-python3.13-limnoria-2026.10.4 \
  /nix/store/x86jqbf4sck8jb73jy3cg24wibqgy195-python3.14-limnoria-2026.10.4 \
  /nix/store/3kjr6mvwcr9dqj3ig83kgrd48h6p3q31-python3.13-limnoria-2026.10.4-dist \
  /nix/store/4h0qrwial72ki5jgwlrqlva06m69ad6d-python3.14-limnoria-2026.10.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q32bw3vdcbbdg69rwb35hp3gd4xay9g5-python3.14-limnoria-2026.10.4-dist \
  /nix/store/f8fs19x94bcbfdaxd2kn9gsd0xqvvv08-python3.13-limnoria-2026.10.4 \
  /nix/store/vxzzcxn0hjn5b6bwlng32pfpbz444x33-python3.13-limnoria-2026.10.4-dist \
  /nix/store/s4498mcwk13fmii7b35x67yzz7cnzqfw-python3.14-limnoria-2026.10.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.limnoria
- python314Packages.limnoria

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.limnoria
- python314Packages.limnoria

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.limnoria
- python314Packages.limnoria
