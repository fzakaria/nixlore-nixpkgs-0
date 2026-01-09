From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] dust: 1.2.3 -> 1.2.4
Date: Fri, 09 Jan 2026 12:06:43 +0000
Message-ID: <478377.c3728644966@nixpkgs.nixlore.dev>
In-Reply-To: <478377@nixpkgs.nixlore.dev>
References: <478377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478377#issuecomment-3728644966
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478377`
Commit: [`dc2caba5cd8dc02f90ad052f33fa797cd4a362c6`](https://github.com/NixOS/nixpkgs/commit/dc2caba5cd8dc02f90ad052f33fa797cd4a362c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc2caba5cd8dc02f90ad052f33fa797cd4a362c6..pull/478377/head))
Merge: [`306a15466186ef54d8afcb670217eed38c4547eb`](https://github.com/NixOS/nixpkgs/commit/306a15466186ef54d8afcb670217eed38c4547eb)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20850782163

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478377-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3ww7zj8scw4xcngkkxiayh1sjdi4426c-du-dust-1.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478377-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m82lywvkw9xl444qn0f1znvg0v8llrbj-du-dust-1.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478377-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ifw7hxwb8l2985yl3pvnfmqzjkw33w4v-du-dust-1.2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478377-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/42bh88fa39qfnazck4n32wlnz53bbm13-du-dust-1.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dust
