From: "Apollo-sudo767" <Apollo-sudo767@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Joplin server init
Date: Sun, 26 Jul 2026 17:29:22 +0000
Message-ID: <546014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546014
X-GitHub-Login: Apollo-sudo767
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
This PR introduces 'joplin-server' at version '3.7.1' that comes bundled with a NixOS service module under 'services.joplin-server'.

The package is under 'pkgs/by-name/jo/joplin-server/package.nix', the module is under 'nixos/modules/services/web-apps/joplin-server.nix', and the homepage for the software is at https://joplinapp.org/

The joplin server allows for self-hosted note synchronization, sharing, and collaboration for Joplin note-taking programs. This pr wraps the official Joplin Server application as well as service modules including PostgreSQL & an SQLite database backend option with local PostgreSQL provisioning. Systemd security sandboxing ('systemdHardening'). Built in reverse proxy integrations for Nginx and Caddy.

- Built on platform:
  - [x ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ x] [NixOS tests] in [nixos/tests].
  - [ x] [Package tests] at `passthru.tests`.
  - [ x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/546014
base-commit: d039d87b9726d8aa3f6c1ffb8c84338762159da5
