From: "DzmingLi" <DzmingLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dxvk_3: init at 3.1.1 and make it the Linux default
Date: Sun, 04 Oct 2026 02:16:58 +0000
Message-ID: <570022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570022
X-GitHub-Login: DzmingLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/doitsujin/dxvk/releases/tag/v3.1.1

Add `dxvk_3` at 3.1.1 and make it the Linux wrapper default. Keep `dxvk_1` and `dxvk_2` for older Wine versions and drivers. Include the new `dxbc-spirv` submodule and adapt the native WSI dependencies.

Built both packages, including 32/64-bit DLLs; game rendering was not tested.

Code, PR text, and Python validation checks were prepared with OpenAI Codex (GPT-6).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570022
base-commit: d8f558516b1b058ec40ca36397766d7a84780028
