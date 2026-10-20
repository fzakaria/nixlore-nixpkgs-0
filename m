From: "metafab" <metafab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] otel-gui: init at 3.1.0
Date: Tue, 20 Oct 2026 23:38:17 +0000
Message-ID: <576596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576596
X-GitHub-Login: metafab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add otel-gui 3.1.0, a lightweight OpenTelemetry viewer for traces, logs, and metrics. The 3.1.0 release adds a read-only MCP server, log import/export, metric datapoint views, embedded documentation, and fixes for Protobuf initialization and shutdown behavior.

The package uses the upstream release tarball and pnpm 11.27.0 dependency lockfile. It enables `strictDeps` and `__structuredAttrs` as required by current Nixpkgs lint rules.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

AI assistance disclosure: This pull request was prepared with GitHub Copilot (gpt-6-luna). The derivation was reviewed; the 3.1.0 build, CLI, and HTTP smoke tests were verified locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576596
base-commit: 10bc851b08290bf174811f2749e8cde4cf29a4d8
