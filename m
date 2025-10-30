From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Thu, 30 Oct 2025 19:45:41 +0000
Message-ID: <453737.c3469794079@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#issuecomment-3469794079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453737`
Commit: [`f4c7b037f649507962981ae9bccf28f51604a3b8`](https://github.com/NixOS/nixpkgs/commit/f4c7b037f649507962981ae9bccf28f51604a3b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4c7b037f649507962981ae9bccf28f51604a3b8..pull/453737/head))
Merge: [`ebcf6fee2ef395bd12c1991b4929023d20a2a85f`](https://github.com/NixOS/nixpkgs/commit/ebcf6fee2ef395bd12c1991b4929023d20a2a85f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18952817320

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz8mg8dssp9dw3f2yjv7njrckwi1jciv-glang-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aa6j9lyi6jmx0jc9wx81npbx488apswj-glang-0.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453737-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndmwwwx4fb7vk31n95hibf3lzf7x38yc-glang-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453737-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yk9zsg2vrjb1cxyn6k7ijakk62zvnfaa-glang-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- glang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- glang
