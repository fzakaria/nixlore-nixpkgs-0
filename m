From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucto: 0.36 -> 0.37
Date: Fri, 23 Oct 2026 04:51:04 +0000
Message-ID: <557556.c6357659014@nixpkgs.nixlore.dev>
In-Reply-To: <557556@nixpkgs.nixlore.dev>
References: <557556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557556#issuecomment-6357659014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557556`
Commit: [`e738eeebbf8033da5585ec650a8adf4c4353917f`](https://github.com/NixOS/nixpkgs/commit/e738eeebbf8033da5585ec650a8adf4c4353917f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e738eeebbf8033da5585ec650a8adf4c4353917f..pull/557556/head))
Merge: [`4082f4f131538180875afe25c6b75ae456821dec`](https://github.com/NixOS/nixpkgs/commit/4082f4f131538180875afe25c6b75ae456821dec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39901811349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pvww2fsaamcqwhzyi6nwc8gmndfh6vh-frog-0.34 \
  /nix/store/2x578s84xmry33h6p4igxhfsl7iw1z98-ucto-0.37
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzn26vh6n9qb6zz0qv6h8fcqqsc4mqni-frog-0.34 \
  /nix/store/9nx7hrzsrjfjiiygcamyccb9gx62gvji-ucto-0.37
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zklfwbcvhnpyhmk7ix7hqyanwcwhl3pg-frog-0.34 \
  /nix/store/ql1j57n672nin6znvpsqdp51821x24rp-ucto-0.37
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- frog
- ucto

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- frog
- ucto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- frog
- ucto
