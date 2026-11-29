From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.grumphp: 2.26.0 -> 2.27.2
Date: Sun, 29 Nov 2026 00:29:52 +0000
Message-ID: <594700.c7248153121@nixpkgs.nixlore.dev>
In-Reply-To: <594700@nixpkgs.nixlore.dev>
References: <594700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594700#issuecomment-7248153121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594700`
Commit: [`4d41669927314c4dc238a709c12e0afdf4a926b2`](https://github.com/NixOS/nixpkgs/commit/4d41669927314c4dc238a709c12e0afdf4a926b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d41669927314c4dc238a709c12e0afdf4a926b2..pull/594700/head))
Merge: [`31625b35dfc13808d89f4ee122466ae389fc578e`](https://github.com/NixOS/nixpkgs/commit/31625b35dfc13808d89f4ee122466ae389fc578e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205048645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qb416i4x0049gbs105n0xcc4v22rr95-grumphp-2.27.2 \
  /nix/store/h17m3rcnjrgcnbn6rn1vqniyxm7lq0rc-grumphp-2.27.2 \
  /nix/store/qqf55lk1zmy1wyfpjirf0j49z9wqany5-grumphp-2.27.2 \
  /nix/store/aq9w5zyz6z2d6x6jcdn3qqlm67dza9f7-grumphp-2.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pclzwpyax0vbgl1960pmxhycra45qia6-grumphp-2.27.2 \
  /nix/store/z4x8y3rl2v1ms6bva2wmhnsyciy8dw7b-grumphp-2.27.2 \
  /nix/store/v6pldnr3sfcwy4avjbac1djb4xmmyapw-grumphp-2.27.2 \
  /nix/store/ri6fbdvggv4ri9cfyjxf5j2yjn5wwlbc-grumphp-2.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a30363j85ply60aldbn5r51pzvk2xfai-grumphp-2.27.2 \
  /nix/store/73pzzn7hm12cskvd81jqss4qyii8cjf5-grumphp-2.27.2 \
  /nix/store/0g84fi3vdbnsh86b3pgnrni3ivp8w1fz-grumphp-2.27.2 \
  /nix/store/fkzhazxdzwywbzb6vg1qhhks022kjrbv-grumphp-2.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php83Packages.grumphp
- phpPackages.grumphp (php85Packages.grumphp)
- php84Packages.grumphp
- php86Packages.grumphp

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php84Packages.grumphp
- phpPackages.grumphp (php85Packages.grumphp)
- php83Packages.grumphp
- php86Packages.grumphp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php83Packages.grumphp
- php84Packages.grumphp
- phpPackages.grumphp (php85Packages.grumphp)
- php86Packages.grumphp
