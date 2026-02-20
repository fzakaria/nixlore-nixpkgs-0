From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sddm-astronaut: refactor, update, reduce closure size, add qweered as a maintainer
Date: Fri, 20 Feb 2026 01:33:23 +0000
Message-ID: <492325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492325
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Tested theme myself, everything works
```nix
CHANGED
[D*] sddm-astronaut    1.0-unstable-2025-01-05 -> 0-unstable-2025-12-06

REMOVED
[R.] gst-libav         1.26.5-dev
[R.] gst-plugins-bad   1.26.5-dev
[R.] gst-plugins-base  1.26.5-dev
[R.] gst-plugins-good  1.26.5-dev
[R.] gstreamer         1.26.5-dev
[R.] gstreamer-vaapi   1.26.5, 1.26.5-dev
[R.] hunspell          1.7.2-bin, 1.7.2-dev
[R*] pipewire          1.4.9-dev
[R.] qtdeclarative     6.10.1-dev
[R.] qtlanguageserver  6.10.1, 6.10.1-dev
[R.] qtmultimedia      6.10.1-dev
[R.] qtquick3d         6.10.1-dev
[R.] qtshadertools     6.10.1-dev
[R.] qtvirtualkeyboard 6.10.1-dev

SIZE: 17.1 GiB -> 17.1 GiB
DIFF: -21.6 MiB
```

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/492325
base-commit: d0eea37ff602cc56e929e809aeaa34e0e5e6eb91
