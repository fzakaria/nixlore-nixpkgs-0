From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-doctor: 8.4.3 -> 8.4.4
Date: Fri, 13 Nov 2026 07:13:55 +0000
Message-ID: <587489.c6846685628@nixpkgs.nixlore.dev>
In-Reply-To: <587489@nixpkgs.nixlore.dev>
References: <587489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587489#issuecomment-6846685628
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587489`
Commit: [`99efb978e90f2a064f5fc58f335f9f7f845f606f`](https://github.com/NixOS/nixpkgs/commit/99efb978e90f2a064f5fc58f335f9f7f845f606f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99efb978e90f2a064f5fc58f335f9f7f845f606f..pull/587489/head))
Merge: [`1480e21fa79a67a72f9bdb6c285d49b22686ba29`](https://github.com/NixOS/nixpkgs/commit/1480e21fa79a67a72f9bdb6c285d49b22686ba29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43383259256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/farmw4rpa4nydyv7qbxndcigy5q7f9ny-ansible-doctor-8.4.4-dist \
  /nix/store/692dbqacgxn6w5xpvwkq69hgxln6iiiy-ansible-doctor-8.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y77x9sncj0nj2pvqkz8yg0zq2h9ca0dg-ansible-doctor-8.4.4-dist \
  /nix/store/46wz3g5pqwp52gqj1mgxagyqzp2v8k6p-ansible-doctor-8.4.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flcqpl2n57r71bbh3z734hxc9ylikig6-ansible-doctor-8.4.4 \
  /nix/store/na9wa9faj80l30xm1f4jnhmld66s3nyc-ansible-doctor-8.4.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ansible-doctor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ansible-doctor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ansible-doctor
