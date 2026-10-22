From: "sinelaw" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fresh-editor: 0.5.3 -> 0.5.4
Date: Thu, 22 Oct 2026 17:52:10 +0000
Message-ID: <577474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577474
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update fresh-editor to 0.5.4.

Changelog: https://github.com/sinelaw/fresh/releases/tag/v0.5.4

Please backport to release-26.05 (`backport release-26.05` label), which currently ships 0.3.6. fresh-editor is a leaf package.

**AI disclosure (per the automation/AI policy):** the commit and this description were prepared with Claude Code (`Assisted-by:` trailer on the commit). The source and cargo hashes come from real fetches (`nix-prefetch-url --unpack` and the `cargoDeps` fixed-output hash), not generated. Reviewed by @sinelaw (upstream author of fresh) before being marked ready.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nix-build -A fresh-editor` on x86_64-linux: checkPhase passed (4886 tests, 0 failures), versionCheckPhase reports `fresh 0.5.4`, `fresh --help` runs.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01VSGHGnaGMjUYzZkz3jscpi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577474
base-commit: 58ab576d69e805893f1f8abd833e79911cb43c38
