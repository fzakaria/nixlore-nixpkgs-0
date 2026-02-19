From: "billy4479" <billy4479@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qimgv: update to `1.0.3-unstable-2026-01-19`, add blur support
Date: Thu, 19 Feb 2026 11:22:59 +0000
Message-ID: <492063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492063
X-GitHub-Login: billy4479
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest commit. This brings better support for Qt6 (currently we set `-DUSE_QT5=OFF` but that flag doesn't even exist on the commit we are building from), improves mouse handling on Wayland, adds some translations and some other general improvements. See the [full diff](https://github.com/easymodo/qimgv/compare/a4d475fae07847be7c106cb628fb97dad51ab920...3127a2d211b124ad4fcf853d01e6df9323bdfdc3) for more context.

I've also turned on support for background blur when using KDE. I'm not sure whether this should be enabled by default or be guarded behind some flag, let me know what you think, I'll update the patch accordingly.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492063
base-commit: 50bac937056c9359a348473ce4003d32bbeaa1cb
