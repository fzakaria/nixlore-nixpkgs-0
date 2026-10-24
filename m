From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-tweaks: 0.2.2 -> 0.2.5
Date: Sat, 24 Oct 2026 22:20:01 +0000
Message-ID: <543211.c6390251123@nixpkgs.nixlore.dev>
In-Reply-To: <543211@nixpkgs.nixlore.dev>
References: <543211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543211#issuecomment-6390251123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 543211 --eval local`
Commit: [`b65781ec2689902835a5645a81fd55177fe72fbd`](https://github.com/NixOS/nixpkgs/commit/b65781ec2689902835a5645a81fd55177fe72fbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b65781ec2689902835a5645a81fd55177fe72fbd..pull/543211/head))
Merge: [`6acb3ee8e67d5fef1d8bd8da2ca2ad843b888a8e`](https://github.com/NixOS/nixpkgs/commit/6acb3ee8e67d5fef1d8bd8da2ca2ad843b888a8e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136129049/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lj6kc8a9d5a3jvb6x8h2sc0qb5l2hv9l-cosmic-ext-tweaks-0.2.5-debug \
  /nix/store/8rf5sfkjy4vx57g8g5iqw3q4pcl24f88-cosmic-ext-tweaks-0.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqv1v76gkslp79419141ksilp6f14cf7-cosmic-ext-tweaks-0.2.5-debug \
  /nix/store/v1520197rw5imi3rv05y97nv20l7krwf-cosmic-ext-tweaks-0.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cosmic-ext-tweaks

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cosmic-ext-tweaks
