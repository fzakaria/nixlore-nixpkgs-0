From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ziggity: init at 0.62.0
Date: Sun, 04 Oct 2026 21:17:50 +0000
Message-ID: <570288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570288
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [ziggity](https://github.com/simoarpe/ziggity) ([homepage](https://ziggity.dev)), a fast, keyboard-driven terminal UI for Git written in Zig.

- Built with `zig_0_17` (upstream's `minimum_zig_version`); Zig deps (libvaxis, zigimg, uucode) are vendored via `zig.fetchDeps`.
- ziggity shells out to `git`, so the binary is wrapped with git appended to `PATH` (a user's own `git` still takes precedence).
- Upstream test suite runs in `checkPhase` (needs git and a throwaway identity); `versionCheckHook` in install check.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

The package and this PR description were drafted with Claude Code (claude-opus-5-5) and reviewed by me.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570288
base-commit: 45d1eb16ca8fe36cfef9e6256ed3c17012fa7d25
