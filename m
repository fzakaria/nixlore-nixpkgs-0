From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siyuan: 3.5.4-dev2 -> 3.5.4-dev4 (fix multiple CVEs)
Date: Tue, 20 Jan 2026 14:28:40 +0000
Message-ID: <481963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481963
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/481885 (https://github.com/siyuan-note/siyuan/security/advisories/GHSA-w836-5gpm-7r93) (upstream fix: https://github.com/siyuan-note/siyuan/issues/16844)
https://github.com/NixOS/nixpkgs/issues/481874 (https://github.com/siyuan-note/siyuan/security/advisories/GHSA-7c6g-g2hx-23vv) (upstream fix: https://github.com/siyuan-note/siyuan/commit/0be7e1d4e0da9aac0da850b7aeb9b50ede7e5bdb)
https://github.com/NixOS/nixpkgs/issues/481873 (https://github.com/siyuan-note/siyuan/security/advisories/GHSA-cv54-7wv7-qxcw)
https://github.com/NixOS/nixpkgs/issues/481868 (https://github.com/siyuan-note/siyuan/security/advisories/GHSA-94c7-g2fj-7682)

Do note that currently there is no NixOS module packaged by us, so it is very likely that people using Siyuan through nixpkgs are using it locally only.

We'll have to backport this to stable.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481963
base-commit: ec637fd4e0dfe814db1ac6b4095bec7b327efcd9
