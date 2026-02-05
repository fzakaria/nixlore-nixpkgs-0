From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fastapi-users{,-db-sqlalchemy)}: init at 15.0.3, 7.0.0
Date: Thu, 05 Feb 2026 02:24:35 +0000
Message-ID: <487106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487106
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# python3Packages.fastapi-users{,-db-sqlalchemy}: init

## Description

Add fastapi-users and fastapi-users-db-sqlalchemy packages.

**fastapi-users** (v15.0.3) - Ready-to-use and customizable users management for FastAPI
- User registration, login, password reset, email verification
- Multiple authentication backends (JWT, cookie, etc.)
- Upstream: https://github.com/fastapi-users/fastapi-users

**fastapi-users-db-sqlalchemy** (v7.0.0) - SQLAlchemy database adapter for fastapi-users
- Upstream: https://github.com/fastapi-users/fastapi-users-db-sqlalchemy

Optional dependencies available via `optional-dependencies` passthru:
- `oauth`: OAuth2 support (httpx-oauth)
- `redis`: Redis token storage
- `sqlalchemy`: SQLAlchemy database adapter

Note: `pythonRelaxDeps` is used for `python-multipart` in fastapi-users (requires >=0.0.21, nixpkgs has 0.0.20).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487106
base-commit: 8bc8462a698f8865d80416facb43e5daab65930e
