From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nordvpn: add novalkun as maintainer
Date: Sat, 12 Sep 2026 13:26:08 +0000
Message-ID: <562592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562592
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself as co-maintainer of the nordvpn package and the NixOS module.

I use both on NixOS and tested 5.3.0 on the host plus 5.4.0 in
https://github.com/NixOS/nixpkgs/pull/561230 (nix build and a QEMU VM).

Commits:
- maintainers: add novalkun
- nordvpn: add novalkun to maintainers
- nixos/nordvpn: add novalkun to maintainers

Leaving `different-error` in `meta.maintainers` (GitHub account 404s).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562592
base-commit: 8bae1da63f3788bf341974374ffbaed9391dc590
