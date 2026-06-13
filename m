From: "IOKernel" <IOKernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] wallos: init at 4.9.5
Date: Sat, 13 Jun 2026 19:31:18 +0000
Message-ID: <531454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454
X-GitHub-Login: IOKernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Wallos](https://github.com/ellite/Wallos), an open-source personal subscription tracker.

This adds:
- `pkgs.wallos`
- `services.wallos`
- a NixOS VM test covering service startup, migrations, admin/OIDC bootstrap, nginx protections, cron execution, and runtime state symlinks
- release note entry for the new NixOS module

 Disclosure: this PR, including the package, module, and tests, was prepared with LLM assistance and manually reviewed before submission. The design was based on manual triage plus AI-assisted analysis.

## Things done

- Built on platform:
 - [x] x86_64-linux
 - [ ] aarch64-linux
 - [ ] x86_64-darwin
 - [ ] aarch64-darwin
- Tested, as applicable:
 - [x] [NixOS tests] in [nixos/tests].
 - [x] [Package tests] at `passthru.tests`.
 - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
 - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
 - [x] Module addition: when adding a new NixOS module.
 - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531454
base-commit: 40c675f82cc7eadbc0ec83bca639b5030900a61c
