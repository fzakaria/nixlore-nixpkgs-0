From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-resume: 2.14.0 -> 2.14.3
Date: Fri, 13 Nov 2026 07:11:38 +0000
Message-ID: <587504.c6846647411@nixpkgs.nixlore.dev>
In-Reply-To: <587504@nixpkgs.nixlore.dev>
References: <587504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587504#issuecomment-6846647411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587504`
Commit: [`6ee894210443fe8c669245168cc01b386cc4e696`](https://github.com/NixOS/nixpkgs/commit/6ee894210443fe8c669245168cc01b386cc4e696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ee894210443fe8c669245168cc01b386cc4e696..pull/587504/head))
Merge: [`3c85b42c0770d6bc3daf4890f16742ee8a2becf0`](https://github.com/NixOS/nixpkgs/commit/3c85b42c0770d6bc3daf4890f16742ee8a2becf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382068384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h284d0sysy07cz89hb06i393w7xn58p-fast-resume-2.14.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w52f9r8k23qlvml2nwl8nznk38xirfdp-fast-resume-2.14.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c505qgs2gnzxahsnjdw6w5m7zsdcsd5-fast-resume-2.14.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fast-resume

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fast-resume

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fast-resume
