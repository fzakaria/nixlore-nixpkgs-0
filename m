From: "josecg23" <josecg23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mattermost: add patches for user limit and free banner removal
Date: Tue, 02 Jun 2026 09:24:32 +0000
Message-ID: <527064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527064
X-GitHub-Login: josecg23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches to remove free editions banner and users limit. Cleaner and more complete version of commit [fc9f1c9](https://github.com/NixOS/nixpkgs/commit/fc9f1c91b2a29ccf1741c0fcf99be7aae4f0b01f).

Example of edition removal
Before:
https://github.com/user-attachments/assets/481bb708-1ce9-4a55-abfa-9991f9039db8
After:
https://github.com/user-attachments/assets/79ff8594-8155-43ca-bb3e-09c15b36edac

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527064
base-commit: 0930cd6dbe5361cc335653190b16fc2c0d25def8
