From: "apcamargo" <apcamargo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tytanic: init at 0.4.1
Date: Mon, 14 Sep 2026 04:29:55 +0000
Message-ID: <563088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563088
X-GitHub-Login: apcamargo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Tytanic](https://typst-community.github.io/tytanic/) v0.4.1 as `pkgs/by-name/ty/tytanic`, a test runner for Typst projects, and add @apcamargo as maintainer.

It ships man pages (generated via `tt util manpage`) and shell completions for bash/fish/zsh (generated via `tt util completion`).

Changelog: https://github.com/typst-community/tytanic/releases/tag/v0.4.1

Automation/AI disclosure: parts of this contribution (the initial `package.nix` draft and PR text) were drafted with assistance from an LLM coding agent. I, Antônio Camargo (@apcamargo), am the responsible person in the loop: I reviewed all of the code, verified the source and cargo hashes, built the package, and ran the functional checks listed below, per the [automation/AI policy].

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
    - via `nixpkgs/nix` Docker container on Apple Silicon hardware
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `tt --version` reports `tytanic 0.4.1` (also verified by `versionCheckHook` during the build)
  - in a minimal Typst project, `tt new hello` + `tt run hello` passes and produces `tests/hello/ref/1.png`
  - `share/bash-completion/completions/tt.bash`, `share/fish/vendor_completions.d/tt.fish`, `share/zsh/site-functions/_tt`, and 16 man pages under `share/man/man1/` are installed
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563088
base-commit: 8d0263ed9442d57fe2beccac1e2f8bf27108e041
