From: "0hlov3" <0hlov3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chainctl: init at 0.2.308
Date: Mon, 13 Jul 2026 08:50:15 +0000
Message-ID: <541357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541357
X-GitHub-Login: 0hlov3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Chainguard's command-line interface (chainctl) for managing Chainguard resources, including container images and IAM.

[https://edu.chainguard.dev/platform/chainctl-usage/how-to-install-chainctl/](https://edu.chainguard.dev/platform/chainctl-usage/how-to-install-chainctl/)

The package uses Chainguard's official prebuilt binaries and supports Linux and macOS on x86_64 and aarch64. Platform-specific sources are fetched from explicit versioned URLs with pinned hashes.

docker-credential-cgr is provided as a symlink to chainctl, matching Chainguard's official packaging.

A custom update script updates the version and hashes for all supported platforms from Chainguard's release metadata.

The package is currently marked as unfree because I could not find a clear public license grant for chainctl.

This contribution was assisted by OpenAI Codex using GPT-5.5. I manually reviewed and validated the resulting changes.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541357
base-commit: 210e8044c96ca07e7f1251ba6e910ed37ffc9a4a
