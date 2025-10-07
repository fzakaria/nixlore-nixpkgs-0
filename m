From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Natscli to 0.3.0
Date: Tue, 07 Oct 2025 17:42:50 +0000
Message-ID: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the `natscli` package from version 0.2.2 to 0.3.0.

Changelog: https://github.com/nats-io/natscli/releases/tag/v0.3.0

The main package was moved upstream from the `cli` subdirectory to the `nats` subdirectory, which required updating the `subPackages` attribute to point to the correct location.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449581
base-commit: ec4d63deb222b65b475150097da36822ea573b62
