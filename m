From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nu_scripts: 0-unstable-2026-10-02 -> 0-unstable-2026-10-23
Date: Fri, 23 Oct 2026 19:20:21 +0000
Message-ID: <578002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578002
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `nu_scripts` to the current upstream HEAD. Upstream changelog: https://github.com/nushell/nu_scripts/compare/3ffc5aa43194bb4d5295dec9fbf0a18b3a2dddfc...ce434708a3d55a2ee0112330a191dec83a35d617

Notable changes since the previous bump (`3ffc5aa`):

- `share/nu_scripts/abbreviations/git`: gains the fish/oh-my-zsh git abbreviations (`g`, `ggsup`, `glom`, `grbom`, `grbomi`, `gcfx`, `ggpnp`, `gcsm`, …) from nushell/nu_scripts#1298, the fix that lets users override any of them without `column_defined_twice` (nushell/nu_scripts#1296), and the `gcsm` alias fix (nushell/nu_scripts#1297).
- `share/nu_scripts/custom-completions` and `share/nu_scripts/modules`: moved to 0-indexed `split column` names (nushell/nu_scripts#1294, nushell/nu_scripts#1295), plus a batch of completion fixes (git, ssh, cargo, claude, pytest).
- Prompt/module fixes: `jalon-git`, `dynamic-load`, `shell_space`.

Verification: built `.#nu_scripts` on aarch64-darwin. The output contains `share/nu_scripts/abbreviations/git/git-abbreviations.nu` with the new entries, and `share/nu_scripts/skills` is still stripped out of `share/nu_scripts` and installed as `share/skills/nu_scripts` by `installAgentSkills`, as before.

## AI assistance

Prepared with OpenCode (DeepSeek V4.1 Flash): the diff, commit message and this description. The commit carries an `Assisted-by:` trailer, and I review the diff and mark this ready for review myself. `nixpkgs-review` was not run; the package was built and its contents inspected manually instead.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (Data-only package: verified the store output instead.)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578002
base-commit: c5a1f3b918cc865372c220f02e40043dd3bffb9f
