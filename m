From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufmt: 0.1.6-unstable-2026-11-13 -> 0.1.6-unstable-2026-11-25
Date: Sun, 29 Nov 2026 07:41:36 +0000
Message-ID: <594905.c7252631323@nixpkgs.nixlore.dev>
In-Reply-To: <594905@nixpkgs.nixlore.dev>
References: <594905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594905#issuecomment-7252631323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594905`
Commit: [`00cf0b16a7c4c5aeb964e8699354a22f03f168c1`](https://github.com/NixOS/nixpkgs/commit/00cf0b16a7c4c5aeb964e8699354a22f03f168c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00cf0b16a7c4c5aeb964e8699354a22f03f168c1..pull/594905/head))
Merge: [`2e040afd672846caad330d2e342e54b9aef4dacd`](https://github.com/NixOS/nixpkgs/commit/2e040afd672846caad330d2e342e54b9aef4dacd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238511116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dri6fl14mlxv71baa44925sxsd6pg6c-nufmt-0.1.6-unstable-2026-11-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pvvngsqsk9vlfsy1wryr696f0fy3ksv-nufmt-0.1.6-unstable-2026-11-25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8dxf2n9b6dv5jy7nhjj7467x218pskkh-nufmt-0.1.6-unstable-2026-11-25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nufmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nufmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nufmt
