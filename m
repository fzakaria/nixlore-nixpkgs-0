From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 12 Apr 2026 05:06:02 +0000
Message-ID: <508813.c4230796386@nixpkgs.nixlore.dev>
In-Reply-To: <508813@nixpkgs.nixlore.dev>
References: <508813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508813#issuecomment-4230796386
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508813`
Commit: [`a1825533122ac5d179af5a3823ced02a2b31b70d`](https://github.com/NixOS/nixpkgs/commit/a1825533122ac5d179af5a3823ced02a2b31b70d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1825533122ac5d179af5a3823ced02a2b31b70d..pull/508813/head))
Merge: [`1b06f9761343b4dff916d9777d398c7c2f11b3ec`](https://github.com/NixOS/nixpkgs/commit/1b06f9761343b4dff916d9777d398c7c2f11b3ec)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24298774585

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508813-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/q60yg8i6xdbhkzyb5liqkx76gmhfszak-hmcl-3.12.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508813-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/78dkj8r533gh2rhdrm1sws0db7vqsahb-hmcl-3.12.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508813-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/z9wssdxfssv9q4lv74hmbs80a741vx38-hmcl-3.12.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508813-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8ir180s6vyi3mpww5yyd5gy2j2fi5y7a-hmcl-3.12.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
