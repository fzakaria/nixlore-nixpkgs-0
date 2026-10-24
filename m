From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autograder: init at 0-unstable-2026-10-27
Date: Sat, 24 Oct 2026 04:02:06 +0000
Message-ID: <429520.c6379609694@nixpkgs.nixlore.dev>
In-Reply-To: <429520@nixpkgs.nixlore.dev>
References: <429520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429520#issuecomment-6379609694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 429520`
Commit: [`6ce141b0c7efdff5c45f45828588f3bc56ee9f2e`](https://github.com/NixOS/nixpkgs/commit/6ce141b0c7efdff5c45f45828588f3bc56ee9f2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ce141b0c7efdff5c45f45828588f3bc56ee9f2e..pull/429520/head))
Merge: [`a039f70d353cc87600f7451d93490ea9d16bc5a6`](https://github.com/NixOS/nixpkgs/commit/a039f70d353cc87600f7451d93490ea9d16bc5a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060438739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7lnpyvcnfsin4522ljj1d8pdxj0bwhc-autograder-0-unstable-2026-08-02-dist \
  /nix/store/gw4fxcp3vvr24vrchhnw72gpnr6kla9d-autograder-0-unstable-2026-08-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zm4qqvz0xix3r0mmi2bkgyxd43i3fb3m-autograder-0-unstable-2026-08-02-dist \
  /nix/store/d3mxmz3d3xk0yfp8zvwi82gb9zgw6f6d-autograder-0-unstable-2026-08-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6lwz39h16vx7n83zm4x8wp2z1dc3r7n-autograder-0-unstable-2026-08-02 \
  /nix/store/r6vcn7maywfbjzid3xw96zn9ca2g4l3b-autograder-0-unstable-2026-08-02-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autograder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autograder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autograder
