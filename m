From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] md2conf: init at 0.6.1
Date: Wed, 22 Jul 2026 16:29:37 +0000
Message-ID: <544603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544603
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

md2conf converts Markdown files to Confluence Storage Format (XHTML) and publishes them to Confluence via the REST API. It supports sections, links, code blocks, images, tables, draw.io/Mermaid/PlantUML diagrams, LaTeX formulas and Confluence labels. Homepage: https://github.com/hunyadi/md2conf

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544603
base-commit: d5bf3451a732b5296c5b8cc86dbcb9121c5ea07d
