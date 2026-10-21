From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Wed, 21 Oct 2026 06:38:17 +0000
Message-ID: <555353.c6309758662@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#issuecomment-6309758662
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 555353`
Commit: [`4d81ccc30cb9090e803d2f895dec4cdc89e9ee64`](https://github.com/NixOS/nixpkgs/commit/4d81ccc30cb9090e803d2f895dec4cdc89e9ee64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d81ccc30cb9090e803d2f895dec4cdc89e9ee64..pull/555353/head))
Merge: [`e0b7e00843af2a9bc489e47dd61383f69f918f3c`](https://github.com/NixOS/nixpkgs/commit/e0b7e00843af2a9bc489e47dd61383f69f918f3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39550414500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4qqpympfs3nhpcbbn6i6ca6svwd8c13-directxtex-may2026 \
  /nix/store/62vsbh4yzqsc84faq6gdaiwxan8wrhj1-spirv-reflect-1.4.363.0 \
  /nix/store/0q88k1c5fds0lfnr3dpqzlbrsg5f1z7z-gpupad-4.5.1 \
  /nix/store/c43s3im7ba09m75anrk7d131xrvzx9aj-directxmath-jun2026
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mhkhynlihg5rzn4r9xyyc5q8r27ka8v9-gpupad-4.5.1 \
  /nix/store/2phn9786ag4jd7ki7p8vd3yh6ra13i0y-spirv-reflect-1.4.363.0 \
  /nix/store/7na0l81ib1xp5cclmz8yf5fypj8mhf12-directxmath-jun2026 \
  /nix/store/x9z6lkih4gb7bw2zvfrv81dri56pqbbs-directxtex-may2026
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc5xbp9argg0x6rdn5vhgf3nf2422bjg-directxmath-jun2026 \
  /nix/store/ajpgaf6dc24jv5y72nvshc8v3wlfqjfv-spirv-reflect-1.4.363.0 \
  /nix/store/ha0y180hyb7d0rmp1w51rg9rdcrx7wz5-directxtex-may2026
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- directxmath
- spirv-reflect
- directxtex
- gpupad

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- directxmath
- spirv-reflect
- directxtex
- gpupad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- directxmath
- directxtex
- spirv-reflect
