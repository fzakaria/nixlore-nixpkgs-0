From: "enjeck" <enjeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Mon, 20 Jul 2026 03:02:39 +0000
Message-ID: <543682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brings `doc/languages-frameworks/javascript.section.md` in line with the [Nixpkgs styleguide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md). The styleguide demands: "Start with the minimal working code. Progressive disclosure. Introduce concepts only when needed."

## Things done

- Add a Quick start with a minimal `buildNpmPackage` example so a working example comes before the reference table
- Replace elided `src = { #... };` in the pnpm and Yarn Berry examples with real `fetchFromGitHub` blocks.
- Move pnpm pinning/Node.js notes into prose and drop inline code comments
- Rewrite the pnpm `diff` to match its example
- Drop hedging
- Use imperative
-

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
GitHub: https://github.com/NixOS/nixpkgs/pull/543682
base-commit: 818edbf5865fc34ace892ea72b2abeed4d2fc2fa
