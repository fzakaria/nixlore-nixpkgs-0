From: "hunterwilkins2" <hunterwilkins2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] metube: init at 2026.04.09
Date: Fri, 10 Apr 2026 22:39:39 +0000
Message-ID: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added [metube](https://github.com/alexta69/metube) self-hosted video downloader package. See [supportedsites.md](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md) for a list of sites that can be downloaded from.

When testing the package locally you must set `DOWNLOAD_DIR`, `TEMP_DIR`, and `STATE_DIR` environment variables to a non-readonly path. Access the site at http://localhost:8081/
```bash
DOWNLOAD_DIR=$PWD \
TEMP_DIR=$PWD \
STATE_DIR=$PWD \
./result/bin/metube
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/508774
base-commit: ea9460ce984e1aca3890ec4348b359c69315588d
