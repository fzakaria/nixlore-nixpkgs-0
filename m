From: "Fl-ris" <Fl-ris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gsender: init at 1.5.7
Date: Fri, 13 Mar 2026 21:46:06 +0000
Message-ID: <499685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499685
X-GitHub-Login: Fl-ris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gsender, an open source G-code sender for GRBL and grblHAL-based CNCs.

Homepage: https://resources.sienci.com/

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499685
base-commit: 7cdabd17939caafd8c3efe4637ccda12f9a57710
