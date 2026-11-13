From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.5.7 -> 4.5.9
Date: Fri, 13 Nov 2026 08:33:24 +0000
Message-ID: <587533.c6848068951@nixpkgs.nixlore.dev>
In-Reply-To: <587533@nixpkgs.nixlore.dev>
References: <587533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587533#issuecomment-6848068951
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587533`
Commit: [`1ae7f1bd54f9ad49fa71ca69e1a13d511aef01ac`](https://github.com/NixOS/nixpkgs/commit/1ae7f1bd54f9ad49fa71ca69e1a13d511aef01ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ae7f1bd54f9ad49fa71ca69e1a13d511aef01ac..pull/587533/head))
Merge: [`56c70f8d434458d3231651fb7eebdcecad8fcbc9`](https://github.com/NixOS/nixpkgs/commit/56c70f8d434458d3231651fb7eebdcecad8fcbc9)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/43393413808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/xamhk1701nnv67q9phn90j4q48bkl7rm-glances-4.5.9 \
  /nix/store/3nrk3ixiacx7z566pi20ml0pq7psz62i-glances-4.5.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/i6mbs7rlkijq9dnjpy3wigjcsrw3qzan-glances-4.5.9 \
  /nix/store/3il5wyi2kp8a412648vkywbhjlhvx53n-glances-4.5.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glances

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glances

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- glances
