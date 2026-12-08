From: "Xu-jinhua" <Xu-jinhua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kimi-code-desktop: init at 1.6.1
Date: Tue, 08 Dec 2026 00:39:32 +0000
Message-ID: <599032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599032
X-GitHub-Login: Xu-jinhua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208003932.HIPSFe-u6qXg_htRb-s8Mlm951YVsB1gjFen9O2-Yv8@z>

Add Kimi Code Desktop 1.6.1 for x86_64-linux.

Kimi Code Desktop is the graphical desktop client for Kimi Code, allowing users to open local projects and interact with the coding agent through a graphical interface.

Homepage: https://www.kimi.com/code
Upstream repository: https://github.com/MoonshotAI/kimi-code
Changelog: https://www.kimi.com/code/docs/en/kimi-code-desktop/changelog.html

This package uses the official DEB release and includes desktop/icon integration, automatic ELF dependency patching, and an FHS runtime for Electron, GPU libraries, and desktop portal detection.

Tests performed:

- Built with `nix-build -A kimi-code-desktop`
- Passed `./ci/nixpkgs-vet.sh master .`
- Validated the desktop entry with `desktop-file-validate`
- Verified application startup, OAuth login, project opening, file preview, integrated terminal, and a read-only agent interaction

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599032
base-commit: 91c290a871f04cffbef3225481c5c717a4eb6b40
