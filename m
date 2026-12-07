From: "frske" <frske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/slskd: escape spaces in shares.directories
Date: Mon, 07 Dec 2026 21:21:01 +0000
Message-ID: <598935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598935
X-GitHub-Login: frske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spaces in shared directories were not escaped correctly, leading to failure to start the service. This PR fixes it with the use of `utils.escapeSystemdExecArg`. All changes tested locally. AI used only to doublecheck. No breaking changes. 


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (not applicable)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. (not applicable)
  - [ ] [NixOS tests] in [nixos/tests]. (not applicable, there are no tests)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598935
base-commit: 698eb5e3e80a4f94815c6313d1bd863548c388d6
