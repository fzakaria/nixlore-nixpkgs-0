From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.plumbum: 1.10.0 -> 2.0.1
Date: Mon, 20 Jul 2026 10:48:42 +0000
Message-ID: <543807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543807
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump `python3Packages.plumbum` from 1.10.0 to 2.0.1 (released Jun 8, 2026).

- New runtime dependency: typing-extensions for Python < 3.13.
- New test dependency: pytest-asyncio (>= 0.21.0) required by upstream.
- Dropped disabled test test_incorrect_login (fixed upstream).
- Dropped disabled test path tests/test_remote.py (fixed upstream).
- New disabled test test_mount_table_parses_only_matching_lines (plumbum.cmd is now a real module; monkeypatching non-existent attributes fails).
- New disabled test path tests/test_ssh_paths.py (requires ssh in sandbox).
- Adopt module.

Assisted-by: OpenCode + DeepSeek v4 Flash

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. — 262 pass, 102 skip, 133 deselected.
- [ ] Ran `nixpkgs-review` on this PR. — Not available (nix-env error in this env). Manual: copier and rpyc build fine.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. — N/A (Python library, no binaries).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543807
base-commit: 805b05500e77cbcda36a49999c82ff62fa256d7e
