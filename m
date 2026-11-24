From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] plantuml: fix build on darwin
Date: Tue, 24 Nov 2026 22:15:51 +0000
Message-ID: <592716.c7146011993@nixpkgs.nixlore.dev>
In-Reply-To: <592716@nixpkgs.nixlore.dev>
References: <592716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592716#issuecomment-7146011993
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 592716`
Commit: [`189ea95e8ad661ffceded601b35b60357e439c4b`](https://github.com/NixOS/nixpkgs/commit/189ea95e8ad661ffceded601b35b60357e439c4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/189ea95e8ad661ffceded601b35b60357e439c4b..pull/592716/head))
Merge: [`3f35c02b886fa576889f7c56b4cf66648c934d1e`](https://github.com/NixOS/nixpkgs/commit/3f35c02b886fa576889f7c56b4cf66648c934d1e)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/45497003257/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- plantuml-c4
:white_check_mark: 9 packages built:

- plantuml
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- autosuspend
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python313Packages.mkdocs-build-plantuml-plugin

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- plantuml
- plantuml-c4
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- autosuspend
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
- python313Packages.mkdocs-build-plantuml-plugin
- python314Packages.mkdocs-build-plantuml-plugin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml-plugin
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
