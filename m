From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: bump electron to v43, clean up
Date: Tue, 25 Aug 2026 22:07:20 +0000
Message-ID: <556548.c5417471405@nixpkgs.nixlore.dev>
In-Reply-To: <556548@nixpkgs.nixlore.dev>
References: <556548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556548#issuecomment-5417471405
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#556548](https://github.com/NixOS/nixpkgs/pull/556548)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 556548`
Commit: [`479bff321a9d397712ab4ef3b180be9d32007c1b`](https://github.com/NixOS/nixpkgs/commit/479bff321a9d397712ab4ef3b180be9d32007c1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/479bff321a9d397712ab4ef3b180be9d32007c1b..pull/556548/head))
Merge: [`f13432ba01c7dcdb0b6b49c009d3b7481ddd0953`](https://github.com/NixOS/nixpkgs/commit/f13432ba01c7dcdb0b6b49c009d3b7481ddd0953)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32903784186/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/iz5w6smkjgi5qvrqd09y0ryvr3g4xhk1-feishin-1.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/qmwch49a0kybhq9hxrhmh7r4rzd66772-feishin-1.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/azkcr6m9acv6im4h4awwibm7qdcbax8j-feishin-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- feishin
