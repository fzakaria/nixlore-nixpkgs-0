From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.16.1 -> 1.16.2
Date: Fri, 06 Nov 2026 03:53:57 +0000
Message-ID: <582826.c6676418107@nixpkgs.nixlore.dev>
In-Reply-To: <582826@nixpkgs.nixlore.dev>
References: <582826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582826#issuecomment-6676418107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582826`
Commit: [`1d99bb7a8e4ecc1156e448ddc4205c7310f9ad21`](https://github.com/NixOS/nixpkgs/commit/1d99bb7a8e4ecc1156e448ddc4205c7310f9ad21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d99bb7a8e4ecc1156e448ddc4205c7310f9ad21..pull/582826/head))
Merge: [`ce6229e2eef583e677e51cbdf3359bc76c595668`](https://github.com/NixOS/nixpkgs/commit/ce6229e2eef583e677e51cbdf3359bc76c595668)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42158263228/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g47225774z0hp9halvr9da5czi8qpzdh-packer-1.16.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m27khfdzcz3zbkgjgn30agqfrh400zvv-packer-1.16.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6na9dva838mlqrbw74aq3sqzidz7r7fk-packer-1.16.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- packer
