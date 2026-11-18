From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.2 -> 5.2.3
Date: Wed, 18 Nov 2026 21:54:13 +0000
Message-ID: <589543.c6992737577@nixpkgs.nixlore.dev>
In-Reply-To: <589543@nixpkgs.nixlore.dev>
References: <589543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589543#issuecomment-6992737577
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589543`
Commit: [`9c9a862fcf53b74c5625d7a892488bc329098efa`](https://github.com/NixOS/nixpkgs/commit/9c9a862fcf53b74c5625d7a892488bc329098efa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c9a862fcf53b74c5625d7a892488bc329098efa..pull/589543/head))
Merge: [`438664fd28e333a275cb2b9bf46e42e787e03930`](https://github.com/NixOS/nixpkgs/commit/438664fd28e333a275cb2b9bf46e42e787e03930)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44402145104/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xhdgfn9lvb2hd7dr8qqqhkza709ldi8b-charles-5.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dlff2zrrvxsylbjlxlgya0whgl2g96y-charles-5.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbiipm91s4nb8phyrijjgvhir703sl7h-charles-5.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- charles (charles5)
