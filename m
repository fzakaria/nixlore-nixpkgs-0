From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.05] tokei: 13.0.0-alpha.8 -> 13.0.0-alpha.9, modernize, adopt
Date: Tue, 29 Jul 2025 17:22:48 +0000
Message-ID: <429408.c3133407441@nixpkgs.nixlore.dev>
In-Reply-To: <429408@nixpkgs.nixlore.dev>
References: <429408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429408#issuecomment-3133407441
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429408`
Commit: [`cfcba627b6ed82dc8f255292213d2d8dc415decc`](https://github.com/NixOS/nixpkgs/commit/cfcba627b6ed82dc8f255292213d2d8dc415decc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfcba627b6ed82dc8f255292213d2d8dc415decc..pull/429408/head))
Merge: [`520ea3d16cb40ef60c611c88d5abfacc6993ae9f`](https://github.com/NixOS/nixpkgs/commit/520ea3d16cb40ef60c611c88d5abfacc6993ae9f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16602637223

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429408-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z7d0s1bc2dwzd07aq5f7gssvp6wq9k4x-tokei-13.0.0-alpha.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429408-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xgy3xqhn46nj1lj3r5gx4mchmm12pzj1-tokei-13.0.0-alpha.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429408-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/61avadxg196vvqkjacl2rlc4dj4qwfb4-tokei-13.0.0-alpha.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tokei
