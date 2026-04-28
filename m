From: "adriansalamon" <adriansalamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] backrest: 1.10.1 -> 1.12.1
Date: Tue, 28 Apr 2026 19:29:43 +0000
Message-ID: <514517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514517
X-GitHub-Login: adriansalamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
- updated backrest to `1.12.1`
- upstream changed build system to vite
- upstream uses inglang which [fetches external urls during build](https://github.com/garethgeorge/backrest/blob/v1.12.1/webui/project.inlang/settings.json), so we patch it
- one of the tests requires adding dummy `index.html.gz`, so we do it, [ref](https://github.com/garethgeorge/backrest/blob/9dd08d0f1f51f4e3871dda79af0a293e4b142291/.github/workflows/test.yml#L37)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

cc: @iedame

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514517
base-commit: df93d91e604914f96c39c8ec5e21770748a390fd
