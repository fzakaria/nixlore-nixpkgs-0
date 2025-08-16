From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ncdu: 2.8.2 -> 2.9
Date: Sat, 16 Aug 2025 16:48:47 +0000
Message-ID: <434268.c3193782759@nixpkgs.nixlore.dev>
In-Reply-To: <434268@nixpkgs.nixlore.dev>
References: <434268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434268#issuecomment-3193782759
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434268`
Commit: [`66c8e771cc2b414473042da8d798bd0a465df13c`](https://github.com/NixOS/nixpkgs/commit/66c8e771cc2b414473042da8d798bd0a465df13c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66c8e771cc2b414473042da8d798bd0a465df13c..pull/434268/head))
Merge: [`6122ea64f7b75b7f90ae735126866192febe46d2`](https://github.com/NixOS/nixpkgs/commit/6122ea64f7b75b7f90ae735126866192febe46d2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17010625206

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434268-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4cjhv9bc7slng8pzrjhpx2wkp0yhfm41-ncdu-2.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434268-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dp6vd2mfwabj43wfnax8ba663056qv9d-ncdu-2.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434268-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/365i7ldqflh65sq58x7lks95h6lyr0g2-ncdu-2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
