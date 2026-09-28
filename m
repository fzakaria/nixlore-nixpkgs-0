From: "fudoge" <fudoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kubeschema: init at 0-unstable-2025-01-13
Date: Mon, 28 Sep 2026 06:00:04 +0000
Message-ID: <567746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567746
X-GitHub-Login: fudoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `kubeschema`, a small CLI for extracting and indexing JSON schemas from a Kubernetes cluster using its OpenAPI v3 API.

`kubeschema` can generate schemas for both built-in Kuberentes resources and installed CRDs, making it useful for editors, language-servers, validation tools, and other tooling that needs schemas matching the actual API surface of a cluster.

Although the upstream project has relatively low release/commit frequency, its core functionality is built around Kubernetes' stable OpenAPI v3 interface rather than maintaining a separate database of Kubernetes API definitions.
As a result, changes to Kubernetes resource or installed CRDs generally do not require corresponding updates to the CLI itself.

Upstream does not currently publish tagged releases, so the package is pinned to a specific commit and uses an `0-unstable-YYYY-MM-DD` versioning.

Assisted-by: ChatGPT (gpt-5.6-sol Medium) for PR comment improvements.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567746
base-commit: 83baa7036bf4246cc9106dc3644827d6891311f0
