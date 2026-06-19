From: "drazere" <drazere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stoat-desktop: 1.3.0 -> 1.4.0
Date: Fri, 19 Jun 2026 19:08:19 +0000
Message-ID: <533391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533391
X-GitHub-Login: drazere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 38 has reached end-of-life and is marked as insecure in Nixpkgs, causing evaluation failures when building systems that include `stoat-desktop`.

Update the package to Electron 42, which is currently supported upstream. This restores buildability on current Nixpkgs revisions and ensures the application receives security fixes from the Electron project.

Closes #504379

## Things done

* Built on platform:

  * [x] x86_64-linux
  * [ ] aarch64-linux
  * [ ] x86_64-darwin
  * [ ] aarch64-darwin
* Tested, as applicable:

  * [ ] NixOS tests in nixos/tests.
  * [ ] Package tests at `passthru.tests`.
  * [ ] Tests in lib/tests or pkgs/test for functions and core functionality.
* [ ] Ran `nixpkgs-review` on this PR.
* [x] Tested basic functionality of the package.
* Nixpkgs Release Notes

  * [ ] Package update: when the change is major or breaking.
* NixOS Release Notes

  * [ ] Module addition: when adding a new NixOS module.
  * [ ] Module update: when the change is significant.
* [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
* [ ] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533391
base-commit: 675cc48dfdc36dac6720b086207d164dd606e4bf
