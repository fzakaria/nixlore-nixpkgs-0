From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylamarzocco: 2.5.6 -> 2.6.0
Date: Thu, 26 Nov 2026 03:05:00 +0000
Message-ID: <593032.c7181379232@nixpkgs.nixlore.dev>
In-Reply-To: <593032@nixpkgs.nixlore.dev>
References: <593032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593032#issuecomment-7181379232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593032`
Commit: [`b412ead9708889ce94662ff8f6aba58cf4e1337a`](https://github.com/NixOS/nixpkgs/commit/b412ead9708889ce94662ff8f6aba58cf4e1337a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b412ead9708889ce94662ff8f6aba58cf4e1337a..pull/593032/head))
Merge: [`601cd665a3eae6ec5b079dad055ea6213912a71c`](https://github.com/NixOS/nixpkgs/commit/601cd665a3eae6ec5b079dad055ea6213912a71c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45745829065/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdqw78l6nxm8x4s6alhdji1kysf8i17v-python3.14-pylamarzocco-2.6.0 \
  /nix/store/gmmmmpm6f28spgh53s30zk5cf3d0bap9-homeassistant-test-lamarzocco-2026.11.3 \
  /nix/store/z609awzgc5f39bsd60a32c3rsymlimi7-python3.13-pylamarzocco-2.6.0 \
  /nix/store/839b5kkgqshwb05iskhdldbafrnk1fig-python3.14-pylamarzocco-2.6.0-dist \
  /nix/store/nly7q95ph9mqjljcyx0bwayn923sb0r0-python3.13-pylamarzocco-2.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0jxsh7b9z2frpfq6frmgif6gc5cg7iv-homeassistant-test-lamarzocco-2026.11.3 \
  /nix/store/h6isdaxs9ljgml8f9ximp0dhbcs4rszl-python3.14-pylamarzocco-2.6.0-dist \
  /nix/store/vnnrzjdc6zq86bd78n17mac11sn1fyzn-python3.13-pylamarzocco-2.6.0 \
  /nix/store/hl3607r7sxajlsxd473816fw4yj9md9q-python3.14-pylamarzocco-2.6.0 \
  /nix/store/j6pksps7ymk7kwh0rkiicmqbgnvv57q5-python3.13-pylamarzocco-2.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fj08isw2pg52a0fxdvi8lbb8p6nw75fh-python3.13-pylamarzocco-2.6.0 \
  /nix/store/qp964v9nnzis57kly5yhlmmavsn3wbk6-python3.14-pylamarzocco-2.6.0 \
  /nix/store/a599dwhgcx5qsvg08a4rrdaqvnvqqirj-python3.13-pylamarzocco-2.6.0-dist \
  /nix/store/ac9wkcfjy4l3q67d1yxyn98g67hn9s28-python3.14-pylamarzocco-2.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pylamarzocco
- python313Packages.pylamarzocco
- tests.home-assistant-components.lamarzocco

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pylamarzocco
- python314Packages.pylamarzocco
- tests.home-assistant-components.lamarzocco

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pylamarzocco
- python314Packages.pylamarzocco
