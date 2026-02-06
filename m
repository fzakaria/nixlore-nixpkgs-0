From: "z1-0" <z1-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dms-greeter: inherit package defaults from dms-shell
Date: Fri, 06 Feb 2026 19:27:15 +0000
Message-ID: <487733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487733
X-GitHub-Login: z1-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `programs.dms-shell.enable` is true, the greeter now automatically uses the dms-shell package and its quickshell dependency from the main program module. This ensures version consistency between the desktop shell and the display manager greeter.

The defaults fall back to pkgs.dms-shell and pkgs.quickshell respectively when the main program module is not enabled.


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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487733
base-commit: 59c46b9688c60168893b9aa23c024deb63bde2bd
