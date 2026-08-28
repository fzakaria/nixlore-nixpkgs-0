From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.nc_py_api: init at 0.31.0
Date: Fri, 28 Aug 2026 13:56:56 +0000
Message-ID: <557391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557391
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Nextcloud Python Framework

Python library that provides a robust and well-documented API that allows developers to interact with and extend Nextcloud's functionality.

## Package update

Update `nc-py-api` from 0.30.3 to 0.31.0.

The upstream 0.31.0 release requires `filelock >= 4.2.10, < 5`, so this also updates `filelock` to 4.2.10 and adds the `python-sbom` and `zipremove` Python packages required by its Hatch build. The corresponding `installer` and `packaging` versions are updated to satisfy `python-sbom`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557391
base-commit: 8543300f1575258a6f4a836d18d5a91060b17f7d
