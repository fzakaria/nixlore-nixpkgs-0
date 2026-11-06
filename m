From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: 5.2.1 -> 5.2.2
Date: Fri, 06 Nov 2026 01:41:41 +0000
Message-ID: <583668.c6674547318@nixpkgs.nixlore.dev>
In-Reply-To: <583668@nixpkgs.nixlore.dev>
References: <583668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583668#issuecomment-6674547318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583668`
Commit: [`748e4c5dedb52f97bf52302b156f22ec08f23273`](https://github.com/NixOS/nixpkgs/commit/748e4c5dedb52f97bf52302b156f22ec08f23273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/748e4c5dedb52f97bf52302b156f22ec08f23273..pull/583668/head))
Merge: [`080b6dab9fcc5c2c5651e40a53d7fcd829716beb`](https://github.com/NixOS/nixpkgs/commit/080b6dab9fcc5c2c5651e40a53d7fcd829716beb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144578977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kdc9wq2d150lbraq0gxk8ff70cdz7kln-clingcon-5.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dayj7la0skxi6p1ylzsv2vxjg96h38i0-clingcon-5.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98zxhqdirqhzw2zgjakxh9nid3qnqyyc-clingcon-5.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clingcon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clingcon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clingcon
