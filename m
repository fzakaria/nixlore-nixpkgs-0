From: "frske" <frske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Servarr additional systemd hardening
Date: Sat, 28 Nov 2026 23:04:25 +0000
Message-ID: <594773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773
X-GitHub-Login: frske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardened lidarr systemd unit and added additional hardening to seerr systemd unit. Both of these hardening have been in use for 2 - 3 months on my server without ever encountering any issue. Useful for "defense in depth" approach.

Am unsure if I should add a line to release notes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (not applicable)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. 
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594773
base-commit: e3f742d015ac8811905685978888d77fb3630b24
