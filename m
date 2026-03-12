From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: expand Wayland window position patch
Date: Thu, 12 Mar 2026 09:20:08 +0000
Message-ID: <499191.c4045182784@nixpkgs.nixlore.dev>
In-Reply-To: <499191@nixpkgs.nixlore.dev>
References: <499191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499191#issuecomment-4045182784
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499191`
Commit: [`8af1b65f04ac18c5d5d3910ef82985ec49f46d9a`](https://github.com/NixOS/nixpkgs/commit/8af1b65f04ac18c5d5d3910ef82985ec49f46d9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8af1b65f04ac18c5d5d3910ef82985ec49f46d9a..pull/499191/head))
Merge: [`7cb8a6d8a763640e826461c9ce2c0ee748f3562e`](https://github.com/NixOS/nixpkgs/commit/7cb8a6d8a763640e826461c9ce2c0ee748f3562e)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/22994585516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499191-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yma8bzhd78sgi3jgwvf8n5n3cb6lvwd7-glfw-minecraft-3.4 \
  /nix/store/bvs04z6154cqskx7amkawpy5nn0qk983-hmcl-3.11.2 \
  /nix/store/j228z9d02iah62fdsrc18pha60050p8b-prismlauncher-10.0.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499191-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/b15p9rpl6qmj4dir7f25rhjx96d4yjai-glfw-minecraft-3.4 \
  /nix/store/r86d5ncww1pky0crj4w3wwcj5cnymks3-hmcl-3.11.2 \
  /nix/store/xj4yxm08vic71rz226xps9haj24pw5hy-prismlauncher-10.0.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499191-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5ijddbmlhk18w7y3vy1lklqvddi39g3s-glfw-minecraft-3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499191-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fh77jypixqmfssfj428ijmrrlk8d51rs-glfw-minecraft-3.4
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- glfw3-minecraft
- hmcl
- prismlauncher

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- glfw3-minecraft
- hmcl
- prismlauncher

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glfw3-minecraft

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glfw3-minecraft
