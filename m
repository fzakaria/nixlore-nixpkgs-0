From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2f: init at 0-unstable-2026-03-21
Date: Wed, 21 Oct 2026 05:07:27 +0000
Message-ID: <502334.c6308531436@nixpkgs.nixlore.dev>
In-Reply-To: <502334@nixpkgs.nixlore.dev>
References: <502334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502334#issuecomment-6308531436
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 502334`
Commit: [`ce497a255fb0187a77fd6ecd29c922bd347bf84f`](https://github.com/NixOS/nixpkgs/commit/ce497a255fb0187a77fd6ecd29c922bd347bf84f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce497a255fb0187a77fd6ecd29c922bd347bf84f..pull/502334/head))
Merge: [`9ca3461fa87ef7a1381362d017371eb355f4e56b`](https://github.com/NixOS/nixpkgs/commit/9ca3461fa87ef7a1381362d017371eb355f4e56b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39546772988/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2njzh641c6zaaw4s25bxara73z2rq09-v2f-0-unstable-2026-03-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yzy2ws6qvg0b615wg8cqsmw0afnl316p-v2f-0-unstable-2026-03-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyhda2gs63y6p2pvrxs4gh1s886krv9g-v2f-0-unstable-2026-03-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- v2f

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- v2f

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- v2f
