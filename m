From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Sat, 16 Aug 2025 22:07:17 +0000
Message-ID: <433755.c3193933474@nixpkgs.nixlore.dev>
In-Reply-To: <433755@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#issuecomment-3193933474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433755`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17013336341

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433755-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fmcqdkg9p9w1038dpyv63p1r4jlwxqy-gophertube-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433755-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d222fixadkhp7fqwg31l2sz9p13669xp-gophertube-2.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433755-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w0c27yh7n1igjv64iwvfdq66fsx3lz7-gophertube-2.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433755-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gfv69gdl52i7w13vbdb38lgzr8i9c9d-gophertube-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gophertube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gophertube

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gophertube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gophertube
