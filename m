From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] filezilla: 3.71.1 -> 3.72.1
Date: Sun, 15 Nov 2026 14:37:57 +0000
Message-ID: <588614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588614
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updated:
-  libfilezilla: 0.58.0 -> 0.59.0
-  fzssh: 1.5.0 -> 1.5.2
-  filezilla: 3.71.1 -> 3.72.1

Changelog:
```
FileZilla Client 3.72.0 released

Fixed vulnerabilities:
- Updated to libfilezilla 0.59.0 and fzssh 1.5.2
- Fixed various crashes
- FTP over TLS: Add strict PROT P requirement, disconnect if input buffer is non-empty after AUTH
- MSW: File editing now disallows setting direct associations to cmd.exe and powershell.exe
- FTP: If the experimental "Strip VMS revisions" is set in filezilla.xml, filenames were not correctly sanitized when connecting to FTP servers configured with server type VMS in the Site Manager
- FTP: Passive mode data connections are now always established to the same IP address as the control connection, this can be reverted to previous behavior in the Site Manager on a per-site basis

FileZilla Client 3.72.1 released
Bugfixes and minor changes:
- macOS: Fixed a regression in toolbar sizing with certain screen resolutions
```

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588614
base-commit: d82985b0dd67cf6099b6bb5fb79cedfe6f896e46
