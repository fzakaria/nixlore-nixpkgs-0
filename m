From: "gerandios" <gerandios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] nixos/authelia: add minimal working example for settings
Date: Fri, 02 Jan 2026 10:38:47 +0000
Message-ID: <476201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476201
X-GitHub-Login: gerandios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Authelia module was missing a minimal configuration example in the `settings` option.
Without required sections like `storage`, `notifier`, `session`, and `authentication_backend`, the service fails to start, causing confusion for users (as seen in issue #475965).

This PR adds a `literalExample` to the `settings` option, demonstrating a basic, functional configuration that satisfies Authelia's startup requirements. It also updates the description to explicitly warn users about these mandatory sections.

Fixes: #475965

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476201
base-commit: 9378e64792068446930d3cec66231a5f98fe8e2c
