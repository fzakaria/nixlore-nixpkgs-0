From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nuitka: 4.2.2 -> 4.4
Date: Sat, 14 Nov 2026 08:16:12 +0000
Message-ID: <587705.c6874402895@nixpkgs.nixlore.dev>
In-Reply-To: <587705@nixpkgs.nixlore.dev>
References: <587705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587705#issuecomment-6874402895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587705`
Commit: [`dbbb167c661549c7b8417d38405765c33d6eb9b2`](https://github.com/NixOS/nixpkgs/commit/dbbb167c661549c7b8417d38405765c33d6eb9b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbbb167c661549c7b8417d38405765c33d6eb9b2..pull/587705/head))
Merge: [`a5a0695eb77ad134a600ce8c18c5e41153214dbd`](https://github.com/NixOS/nixpkgs/commit/a5a0695eb77ad134a600ce8c18c5e41153214dbd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571841213/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xxf98ljzvy4dv4g2m3pi8vcprgbw6zp-python3.14-nuitka-4.3.5 \
  /nix/store/2sd4y0iv83pwdqbhp39yi4k8xmhcml1c-python3.14-nuitka-4.3.5-dist \
  /nix/store/znfaya2mcvl6b64qydlc263grvdp0lxh-python3.13-nuitka-4.3.5-dist \
  /nix/store/m3p0lz9j4kg7vnxf60ggijcma4fchgdh-python3.13-nuitka-4.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yg7j0r8r9fx3mn1f5vp1cdgc1kx104fx-python3.13-nuitka-4.3.5-dist \
  /nix/store/94hhb2wpdkd7l31ngbx4pdn1gjamqz62-python3.14-nuitka-4.3.5-dist \
  /nix/store/gg8rdfmvwhsy83jsl016f7ng190iarpk-python3.14-nuitka-4.3.5 \
  /nix/store/627g1fyl6wahk3h45218r70547j9fsha-python3.13-nuitka-4.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.nuitka
- python313Packages.nuitka

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nuitka
- python314Packages.nuitka
