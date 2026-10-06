From: "Latias94" <Latias94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] merman-cli: init at 0.10.0
Date: Tue, 06 Oct 2026 09:35:01 +0000
Message-ID: <570822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570822
X-GitHub-Login: Latias94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Merman CLI](https://github.com/Latias94/merman) 0.10.0, a headless Mermaid-compatible renderer and linter.

Builds the full CLI with math and native fonts, links system AWS-LC, and installs shell completions and manual pages.

[Native builds and installed-command tests](https://github.com/Latias94/merman/actions/runs/43178015349) passed on all three platforms below, including SVG/PNG/JPEG/PDF rendering and the version test. [`nixpkgs-review`](https://github.com/Latias94/merman/actions/runs/43184467835) passed on the updated PR head for the package and version test on x86_64-linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all installed binaries.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.

OpenAI Codex (GPT-6) assisted with packaging, the linked verification workflow, and this description.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570822
base-commit: 04db1a492af62c73fb38fc492b82bfc38023d022
