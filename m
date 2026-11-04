From: "marvinvr" <marvinvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mmux: init at 0.13.18
Date: Wed, 04 Nov 2026 19:53:48 +0000
Message-ID: <583302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583302
X-GitHub-Login: marvinvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [mmux](https://mmux.org), a persistent terminal multiplexer for AI coding agents and dev processes (ratatui TUI on top of tmux). I'm the upstream author and will maintain it here.

tmux and git are needed at runtime, so they're appended to `PATH` via a wrapper (suffix, so a user's own tmux/git still wins). The built-in self-updater is compiled out for non-release builds, so it stays inert here.

AI disclosure: the package expression, commits and this description were drafted with Claude Code (Claude Opus 5.5); commits carry an `Assisted-by:` trailer. Opened as a draft until I've reviewed it myself. Built and tested on aarch64-linux only so far; x86_64-linux and darwin still to be confirmed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

https://claude.ai/code/session_01JyHejJ63uBwfvxxoeNGKaD

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583302
base-commit: dd75b0f76296941cae76c47cbcbd3e991142d050
