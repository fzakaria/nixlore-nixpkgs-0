From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgpkg: 0.48.3 -> 0.49.0
Date: Thu, 12 Nov 2026 15:45:25 +0000
Message-ID: <587161.c6828305040@nixpkgs.nixlore.dev>
In-Reply-To: <587161@nixpkgs.nixlore.dev>
References: <587161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587161#issuecomment-6828305040
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587161`
Commit: [`b1e24ffe445b53cd5529ba4fc56b4c476c7b9857`](https://github.com/NixOS/nixpkgs/commit/b1e24ffe445b53cd5529ba4fc56b4c476c7b9857) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1e24ffe445b53cd5529ba4fc56b4c476c7b9857..pull/587161/head))
Merge: [`49fb7b26d72c0731bdee111dd89e5c988ebb1b73`](https://github.com/NixOS/nixpkgs/commit/49fb7b26d72c0731bdee111dd89e5c988ebb1b73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43246441846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1j8dbc7bcp23zmfjqly0kx6qf9qg901-imgpkg-0.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbdpc08fs6iv28v1nrj56yg8ml8iasnj-imgpkg-0.49.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6774idfna2n5wnajmk78vk01sr8vv6g-imgpkg-0.49.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- imgpkg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- imgpkg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- imgpkg
