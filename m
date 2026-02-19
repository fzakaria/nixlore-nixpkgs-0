From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lidarr: build from source
Date: Thu, 19 Feb 2026 23:28:02 +0000
Message-ID: <492299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492299
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR rewrites the `lidarr` package so that it's built from source, similar to `radarr` and `sonarr`, and makes the implementations of all 3 as similar as possible.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Maintainer CC

### Radarr

@purcell
@nyanloutre

### Sonarr

@purcell
@tie
@niklaskorz

### Lidarr

@ramonacat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492299
base-commit: ae803d0a60e08640bb6d9d5d85c0d2ecf49a2ff6
