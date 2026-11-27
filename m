From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytask: 0.6.0 -> 0.7.0
Date: Fri, 27 Nov 2026 05:35:36 +0000
Message-ID: <593484.c7210768099@nixpkgs.nixlore.dev>
In-Reply-To: <593484@nixpkgs.nixlore.dev>
References: <593484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593484#issuecomment-7210768099
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593484`
Commit: [`d6095568226e70b3f6f71a00ddf89a96a8d3a977`](https://github.com/NixOS/nixpkgs/commit/d6095568226e70b3f6f71a00ddf89a96a8d3a977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6095568226e70b3f6f71a00ddf89a96a8d3a977..pull/593484/head))
Merge: [`401c2518ba5e604266f8d6c2b8d574c9486e1b45`](https://github.com/NixOS/nixpkgs/commit/401c2518ba5e604266f8d6c2b8d574c9486e1b45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945935476/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgfb6npfas7fcfd4n1034nmr14f8kk3f-python3.14-pytask-0.7.0 \
  /nix/store/xwcnzdf3gwpcqfj15fpryjyps9297bv7-python3.14-pytask-0.7.0-dist \
  /nix/store/csfwlj34amqlsw9nj1dxhllhx700gbjw-python3.13-pytask-0.7.0 \
  /nix/store/69dc35lgz1h0qz86x7xwvlfk8hyc7x4w-python3.13-pytask-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sipkwgjx374i4638imazqnx0dz12npba-python3.13-pytask-0.7.0-dist \
  /nix/store/1p7s2gbjkr16kp6pj9a1a8phsv8a7gvc-python3.14-pytask-0.7.0-dist \
  /nix/store/xlj1lj9sjrykpri37rrkfpcff68rq4qa-python3.14-pytask-0.7.0 \
  /nix/store/aylpdybmfv60lwpaxch1y0y9l91dxx7p-python3.13-pytask-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jyv2lk5y8zx5zwgfysvzj3zkypfggkbf-python3.14-pytask-0.7.0 \
  /nix/store/gryd3mzxqzsmhwxqyx8ng728hlb3qgb5-python3.13-pytask-0.7.0 \
  /nix/store/b8kq7wd6rgbp2zgrvn90rxhy4d6kl7a0-python3.13-pytask-0.7.0-dist \
  /nix/store/hqfpakcfgjzdb9wfslp1br04jnik1jk6-python3.14-pytask-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pytask
- python313Packages.pytask

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pytask
- python313Packages.pytask

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pytask
- python314Packages.pytask
