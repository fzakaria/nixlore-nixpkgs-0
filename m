From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mistral-vibe: 2.23.3 -> 2.24.0
Date: Thu, 06 Aug 2026 18:10:21 +0000
Message-ID: <549949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549949
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Diff: [mistralai/mistral-vibe@v2.23.3...v2.24.0](https://github.com/mistralai/mistral-vibe/compare/v2.23.3...v2.24.0)
Changelog: [https://github.com/mistralai/mistral-vibe/blob/v2.24.0/CHANGELOG.md](https://github.com/mistralai/mistral-vibe/blob/v2.24.0/CHANGELOG.md)

Diff: [mistralai/client-python@v2.8.0...v2.9.1](https://github.com/mistralai/client-python/compare/v2.8.0...v2.9.1)
Changelog: [https://github.com/mistralai/client-python/blob/v2.9.1/RELEASES.md](https://github.com/mistralai/client-python/blob/v2.9.1/RELEASES.md)

Diff: [agentclientprotocol/python-sdk@0.11.1...0.12.0](https://github.com/agentclientprotocol/python-sdk/compare/0.11.1...0.12.0)
Changelog: [https://github.com/agentclientprotocol/python-sdk/releases/tag/0.12.0](https://github.com/agentclientprotocol/python-sdk/releases/tag/0.12.0)

The Mistral Vibe test exclusions were narrowed to only failures reproduced in the Nix sandbox.

cc @GaetanLepage @shikanime @mana-byte

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at passthru.tests.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and core functionality.
- [x] Ran [nixpkgs-review](https://github.com/Mic92/nixpkgs-review#usage). See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in ./result/bin/.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [ ] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549949
base-commit: eb2621d85a0214c7a40dccd983844fc674c60fdd
