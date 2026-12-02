From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] onlykey-cli: 1.2.10 -> 1.3.1; onlykey-agent: 1.1.15 -> 1.1.17; python3Packages.kyber-py: init at 1.2
Date: Wed, 02 Dec 2026 04:13:51 +0000
Message-ID: <596415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596415
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- python-onlykey: https://github.com/trustcrypto/python-onlykey/compare/v1.2.9...v1.3.1
- lib-agent: https://github.com/trustcrypto/lib-agent/releases/tag/v1.0.9
- onlykey-agent: https://pypi.org/project/onlykey-agent/1.1.17/
- kyber-py: https://github.com/GiacomoPope/kyber-py

Fixes #536185
Supersedes #427262

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

nixpkgs-review result
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596415 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "python3.14-ecdsa-0.19.2" "python3.13-ecdsa-0.19.2" ]; }'`
Commit: `1562ddb966fcc9e37ec6f25f8cef35301eca391d`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- onlykey-agent
- onlykey-cli
- python313Packages.kyber-py
- python314Packages.kyber-py

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- onlykey-agent
- onlykey-cli
- python313Packages.kyber-py
- python314Packages.kyber-py

---
Assisted-by: Claude Code (Claude Opus 5.5)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596415
base-commit: 460e2d57e2e6f2235ca68782467d0702e36dd712
