From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stremio-linux-shell: 1.0.0-beta.13 -> 1.0.2
Date: Tue, 23 Jun 2026 19:20:59 +0000
Message-ID: <534711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534711
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.14
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.15
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.16
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.1
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.2

Diff: https://github.com/Stremio/stremio-linux-shell/compare/v1.0.0-beta.13...v1.0.2

Is this ok to backport? I'm not sure since upstream did kind of a major rewrite. However if we don't backport, we will need to stay on an old CEF (i.e. Chromium) version for stremio for the 26.05 cycle unless we come up with a patch that fixes the problem mentioned in https://github.com/NixOS/nixpkgs/pull/522930#pullrequestreview-4539564804.

Closes https://github.com/NixOS/nixpkgs/issues/518706

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534711
base-commit: d4aba47551044ebd237ed70fb4c96ddde89c64cd
