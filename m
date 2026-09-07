From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] metabase: 0.59.2 -> 0.63.5
Date: Mon, 07 Sep 2026 14:39:04 +0000
Message-ID: <560904.c5572232341@nixpkgs.nixlore.dev>
In-Reply-To: <560904@nixpkgs.nixlore.dev>
References: <560904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560904#issuecomment-5572232341
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#560904](https://github.com/NixOS/nixpkgs/pull/560904)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560904`
Commit: [`fc65fcdf491b6411abbfe5b8f2aec5d84ba3a399`](https://github.com/NixOS/nixpkgs/commit/fc65fcdf491b6411abbfe5b8f2aec5d84ba3a399) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc65fcdf491b6411abbfe5b8f2aec5d84ba3a399..pull/560904/head))
Merge: [`f97a47c1229f279af4c778e30e22e936c824b0cb`](https://github.com/NixOS/nixpkgs/commit/f97a47c1229f279af4c778e30e22e936c824b0cb)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/34133458511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/w8rkap6r35hlb1332k3kcb4wz5irfby3-metabase-0.63.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/5cgb8d9fpfs5n0xf9hqc1qhih05kv7v2-metabase-0.63.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/d0g4sim9khz0nr3ayp93519pr0cw8cgz-metabase-0.63.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/sgrbawj7q0xsg56j2vpjz1nx89iwxc42-metabase-0.63.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metabase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metabase

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metabase

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metabase
