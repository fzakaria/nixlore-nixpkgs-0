From: "filiptronicek" <filiptronicek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 13:51:09 +0000
Message-ID: <529948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948
X-GitHub-Login: filiptronicek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there 👋, I'm Filip, an SWE at [Ona](https://ona.com/) and a big Nix fan.

This PR proposes to add the Ona CLI for managing Ona environments locally to the registry. As a disclaimer, the contribution itself was made by GPT 5.5. The CLI's code is proprietary, but it includes well-known endpoints for updating.

I hope the agent figured out the rest of the structure of this PR correctly, but very sorry for me overlooking something crucial in the process of my first contribution here!

---

The package installs the upstream released binary as `ona`, matching the command name users run. It is marked unfree and uses the published per-platform release digests from the Ona CLI stable manifest. A custom `passthru.updateScript` is included because upstream publishes the current stable version through `https://releases.gitpod.io/cli/stable/manifest.json` rather than GitHub release tags.

Assisted-by: Ona Codex (GPT-5)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529948
base-commit: 4d5600ee3b5b9bf4a7e7b971cef4a88374d594f5
