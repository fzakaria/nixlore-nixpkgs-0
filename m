From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains-jdk: 25.0.3b508.4 -> 25.0.4.1b583.48
Date: Mon, 31 Aug 2026 22:53:05 +0000
Message-ID: <558606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558606
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update jetbrains.jcef from 1207 to 1231 (CEF 144.0.15 to 150.0.14) and use upstream’s Thrift 0.23 pin.

Release notes:
https://github.com/JetBrains/JetBrainsRuntime/releases/tag/jbr-release-25.0.4.1b583.48

JCEF comparison:
https://github.com/JetBrains/jcef/compare/fa677024a129747bd8cb05447af8918c494e4af7...5a9c64ca090f24d1d037de7b3edca2ee5607c995

https://github.com/user-attachments/assets/0c908a40-34cd-4954-83f7-50878e34a90a

@theCapypara @jamesward

jetbrains idea has switched to vanilla JBR. And we should switch to `jetbrains.jdk-no-jcef` to match upstream (https://github.com/NixOS/nixpkgs/blob/53c17c0c5051b6b5027a857a33e27f6fc75aa925/pkgs/applications/editors/jetbrains/default.nix#L25).  We may also rename `jdk-no-jcef` to `jdk` at some point.

Assisted-by: Codex (GPT-5)

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558606
base-commit: 53c17c0c5051b6b5027a857a33e27f6fc75aa925
