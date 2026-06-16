From: "ajsb85" <ajsb85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] netlist2svg: init at 1.1.5
Date: Tue, 16 Jun 2026 05:16:55 +0000
Message-ID: <532190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532190
X-GitHub-Login: ajsb85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the **Netlist2SVG** package, a modernized fork of the original `netlistsvg` project. 

Netlist2SVG draws SVG digital circuit schematics from Yosys JSON netlists. This fork introduces several key improvements:
- **Project Renaming:** Consistent naming as Netlist2SVG across all components.
- **Theme Support:** Native support for both light and dark modes within a single SVG file using CSS media queries.
- **Deterministic Builds:** Includes a `package-lock.json` to ensure reproducible builds and simplify maintenance for downstream distributors like Nixpkgs.
- **Automated CI/CD:** Modernized build pipeline with NPM Trusted Publishing and supply chain security audits.

## Things done

- Built on platform:
  - [x] x86_64-linux (Verified during SRI hash calculation)
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests` (Includes a Yosys-based integration test synthesizing and rendering `test.v`).
- [x] Tested basic functionality of all binary files.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532190
base-commit: 567a49d1913ce81ac6e9582e3553dd90a955875f
