From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.doublemetaphone: 1.2i -> 1.2
Date: Sat, 31 Oct 2026 04:23:02 +0000
Message-ID: <522187.c6538952538@nixpkgs.nixlore.dev>
In-Reply-To: <522187@nixpkgs.nixlore.dev>
References: <522187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522187#issuecomment-6538952538
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522187 --eval local`
Commit: [`d5ae4f3452803b95c1248f821b0268f4163e5980`](https://github.com/NixOS/nixpkgs/commit/d5ae4f3452803b95c1248f821b0268f4163e5980) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5ae4f3452803b95c1248f821b0268f4163e5980..pull/522187/head))
Merge: [`d4e12f96be4236b297a9e4b956c2fe8003514109`](https://github.com/NixOS/nixpkgs/commit/d4e12f96be4236b297a9e4b956c2fe8003514109)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41162548227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhqyslv0rbm9p9qmv025v440dwy932vq-python3.13-doublemetaphone-1.2-dist \
  /nix/store/5bzlxhnpf1sd5hywj4cgp212s71s3v31-python3.14-doublemetaphone-1.2-dist \
  /nix/store/cxfv1yabzqypr2gj02rw4q611wrqymm0-python3.14-doublemetaphone-1.2 \
  /nix/store/j1523wa3r2vrfxhhfjxyxw29is0rnpn9-python3.13-doublemetaphone-1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8brd8w6gv6haa21dwwhlizyqxm1agbva-python3.13-doublemetaphone-1.2-dist \
  /nix/store/pgm79yc10925fgldrdmjhr7ysfp2gk3r-python3.13-doublemetaphone-1.2 \
  /nix/store/ic0nwbfpjxgj0x4vk81xiipraww3w1i5-python3.14-doublemetaphone-1.2 \
  /nix/store/f4k5lmv8gvw5crwpcnvclwxqj6x70qp2-python3.14-doublemetaphone-1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqk2hhx2amqmjlnvpajv6pqc0k8h3yan-python3.14-doublemetaphone-1.2-dist \
  /nix/store/v6v9c11qln976n3sxx91b21wrb08pvbl-python3.13-doublemetaphone-1.2 \
  /nix/store/liq068kdvzjx0yxh8zs94lja4gw7nrj6-python3.13-doublemetaphone-1.2-dist \
  /nix/store/r1cgr0jgpf6mmk969xwlgk7sswbjjirk-python3.14-doublemetaphone-1.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.dedupe
- python314Packages.dedupe

  :white_check_mark: 2 packages built:

- python313Packages.doublemetaphone
- python314Packages.doublemetaphone

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.dedupe
- python313Packages.dedupe

  :white_check_mark: 2 packages built:

- python313Packages.doublemetaphone
- python314Packages.doublemetaphone

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.dedupe
- python314Packages.dedupe

  :white_check_mark: 2 packages built:

- python313Packages.doublemetaphone
- python314Packages.doublemetaphone
