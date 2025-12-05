From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] clorinde: 1.1.1 -> 1.2.0
Date: Fri, 05 Dec 2025 06:41:09 +0000
Message-ID: <468020.c3615518594@nixpkgs.nixlore.dev>
In-Reply-To: <468020@nixpkgs.nixlore.dev>
References: <468020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468020#issuecomment-3615518594
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468020`
Commit: [`6d5f72af92acd3524ec9c4f9ca6653e10fcd7b51`](https://github.com/NixOS/nixpkgs/commit/6d5f72af92acd3524ec9c4f9ca6653e10fcd7b51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d5f72af92acd3524ec9c4f9ca6653e10fcd7b51..pull/468020/head))
Merge: [`412b1f69c17ad0562ab33ab9af4faec86dbda517`](https://github.com/NixOS/nixpkgs/commit/412b1f69c17ad0562ab33ab9af4faec86dbda517)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19954814058

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468020-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5ji8lh26dnnxza538kd48ksv6jkcx9pg-clorinde-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468020-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yx01nq4b824gx85i362j3knrgz3nrs08-clorinde-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468020-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vf2hr5vq3v9msvax5q5cmz3an97gvz4m-clorinde-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468020-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kp4yfy28fk7mp97h6jqz60wn3n7sn77v-clorinde-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clorinde
