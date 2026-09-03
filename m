From: "devcheckra1n" <devcheckra1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bytefetch: init at 1.0.0
Date: Thu, 03 Sep 2026 22:16:57 +0000
Message-ID: <559673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559673
X-GitHub-Login: devcheckra1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bytefetch is a small system information tool. It prints what a fetch tool
normally shows without starting a subprocess, reading from sysctl, IORegistry,
/proc, /sys and getifaddrs, and writing the output in a single write().

Homepage: https://codeberg.org/devcheckra1n/bytefetch

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

To be precise about what the boxes above do and do not claim: the package and its
`passthru.tests.version` were built on aarch64-darwin and the resulting binary was
run. No Linux build has been done through Nix, only a plain compile in a container,
so both Linux boxes are left unticked. `nixpkgs-review` was not run. There are no
NixOS module changes and no release note changes, so those are not applicable.

Disclosure per the automation/AI policy: the writing of this package and its Nix expression was assisted by Claude Code (claude-opus-5). I manually parsed / reviewed and tested the result before
submission.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559673
base-commit: fbbf12c9b2fb6b040a0cdbbc629b0329b2bcac05
