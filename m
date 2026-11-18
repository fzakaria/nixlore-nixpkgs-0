From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: 0.3.1 -> 0.3.2
Date: Wed, 18 Nov 2026 21:23:03 +0000
Message-ID: <589960.c6992036352@nixpkgs.nixlore.dev>
In-Reply-To: <589960@nixpkgs.nixlore.dev>
References: <589960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589960#issuecomment-6992036352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589960`
Commit: [`3d1c1ce165b8579006229d2061fa25b202dbeb7a`](https://github.com/NixOS/nixpkgs/commit/3d1c1ce165b8579006229d2061fa25b202dbeb7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d1c1ce165b8579006229d2061fa25b202dbeb7a..pull/589960/head))
Merge: [`45cc0b6d06814f8e23eaf945a762a90b3fb16fc5`](https://github.com/NixOS/nixpkgs/commit/45cc0b6d06814f8e23eaf945a762a90b3fb16fc5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44370690804/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvbv1biq5k9618smq6kzpszrvlk94zmz-charge-lnd-0.3.2-dist \
  /nix/store/2kgazpy9l50igrj0xy9vp7kccq9ccqa9-charge-lnd-0.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k45fspphrll7wrd4idh1ysa10nbqcqb6-charge-lnd-0.3.2 \
  /nix/store/n4zxckbd1pw16i9c0rf12dp8acrpg838-charge-lnd-0.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cff04m3v6r1x2zrv4ipq7hkyqhs7ibi7-charge-lnd-0.3.2-dist \
  /nix/store/638d6xrx5wg11rx511h9rv0prjy68bz7-charge-lnd-0.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- charge-lnd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- charge-lnd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- charge-lnd
