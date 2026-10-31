From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wn: 0.14.0 -> 1.1.1
Date: Sat, 31 Oct 2026 13:12:12 +0000
Message-ID: <487865.c6543806431@nixpkgs.nixlore.dev>
In-Reply-To: <487865@nixpkgs.nixlore.dev>
References: <487865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487865#issuecomment-6543806431
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 487865`
Commit: [`b4f5017516da92b158dafb6e12160dbfea386a63`](https://github.com/NixOS/nixpkgs/commit/b4f5017516da92b158dafb6e12160dbfea386a63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4f5017516da92b158dafb6e12160dbfea386a63..pull/487865/head))
Merge: [`769ea2a474ba8dd110dc90f9c03ed47c74497418`](https://github.com/NixOS/nixpkgs/commit/769ea2a474ba8dd110dc90f9c03ed47c74497418)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41203043059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw0bilrl1ph5g9yamfsvzdvzys3mcdvq-python3.13-wn-1.1.1-dist \
  /nix/store/l4h9didzym71my1cv9cvp26jwk9az7jd-python3.13-wn-1.1.1 \
  /nix/store/bn6fff2r97zl5js1vl72x8rdrlpbalqk-python3.14-wn-1.1.1-dist \
  /nix/store/qmij8ggwr94as34wvcaiyj4ywfd4jnz5-python3.14-wn-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy804b4ac82q08cpfrs5nk83qyn9v8ni-python3.13-wn-1.1.1 \
  /nix/store/d4kiibzh4fqz71bshg1fvc60y6add4fz-python3.14-wn-1.1.1-dist \
  /nix/store/g7crpk25kwj6ssdx0a9if5gxmc1vrqg1-python3.14-wn-1.1.1 \
  /nix/store/wax4vb3f6k4ippl2jnfd5ciz8jlz1dja-python3.13-wn-1.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3r4hdbbqq3pjxy9z7pa470h976smnn4-python3.13-wn-1.1.1-dist \
  /nix/store/n8akpa3jvqmfawa76m2k4awyi1wy25jw-python3.14-wn-1.1.1-dist \
  /nix/store/g468wkfxrzgf1pbrlqkvjcji8n1hga25-python3.13-wn-1.1.1 \
  /nix/store/vxc36y5spnz6vp5d6fhks60231y4q6g3-python3.14-wn-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.wn
- python313Packages.wn

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.wn
- python313Packages.wn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.wn
- python314Packages.wn
