From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocomelit: 2.0.7 -> 3.0.0
Date: Thu, 22 Oct 2026 17:00:45 +0000
Message-ID: <564276.c6346447361@nixpkgs.nixlore.dev>
In-Reply-To: <564276@nixpkgs.nixlore.dev>
References: <564276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564276#issuecomment-6346447361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564276`
Commit: [`1613b804ba4047f9d233e2337e2c6c8a6c54d1f8`](https://github.com/NixOS/nixpkgs/commit/1613b804ba4047f9d233e2337e2c6c8a6c54d1f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1613b804ba4047f9d233e2337e2c6c8a6c54d1f8..pull/564276/head))
Merge: [`41617ba4da7e164ad87931ab4a15b2add4d046ee`](https://github.com/NixOS/nixpkgs/commit/41617ba4da7e164ad87931ab4a15b2add4d046ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39801787021/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fxllfylx93mj2id5ly3hjxrkbjnydlza-python3.13-aiocomelit-3.0.0 \
  /nix/store/f0ln4af1q0j7czy2yhm7byrrdc8z5bv5-python3.13-aiocomelit-3.0.0-dist \
  /nix/store/4bl6k2h14i74kwggyvjvs08idqv99b02-homeassistant-test-comelit-2026.10.2 \
  /nix/store/62rn5nb3h08j6z4m9nsvm9g8816svyyl-python3.14-aiocomelit-3.0.0-dist \
  /nix/store/b8ar4w6hfnx1ayfn7r8q79jsjlg4vzq2-python3.14-aiocomelit-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r8qzv5a8v6bdvgpbp4pag9pd1jvlhy5c-python3.14-aiocomelit-3.0.0 \
  /nix/store/233jzgrx38b8iycnpqiv98s73khqdvq6-python3.14-aiocomelit-3.0.0-dist \
  /nix/store/b4ca08l3jf15vika2q584cvhwbxzyg3s-python3.13-aiocomelit-3.0.0-dist \
  /nix/store/arfhrdfwr2axiz2p74si8rd43c948al4-homeassistant-test-comelit-2026.10.2 \
  /nix/store/h6jq443w3hkhqp5jnsdnglzq3nik12v5-python3.13-aiocomelit-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abjib7183mi4jndfyq7rijvli5a37cs0-python3.14-aiocomelit-3.0.0 \
  /nix/store/45mg11cxp8b5wlcza35iikp0k62q1l8i-python3.14-aiocomelit-3.0.0-dist \
  /nix/store/w5ha0z0f58y41q7s090gww95j6w22fij-python3.13-aiocomelit-3.0.0-dist \
  /nix/store/djcxkaqzvr4mjcrlm5wh0wfwsv06gkfx-python3.13-aiocomelit-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aiocomelit
- python313Packages.aiocomelit
- tests.home-assistant-components.comelit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aiocomelit
- python313Packages.aiocomelit
- tests.home-assistant-components.comelit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aiocomelit
- python314Packages.aiocomelit
