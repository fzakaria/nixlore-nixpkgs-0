From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Mon, 20 Jul 2026 07:02:41 +0000
Message-ID: <534611.c5019604878@nixpkgs.nixlore.dev>
In-Reply-To: <534611@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#issuecomment-5019604878
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the nix daemon repeatedly disconnecting in nixpkgs-review-gha https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/29723130549/job/88290200367#step:6:1892 ??

Local review builds work just fine:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534611`
Commit: `6aa7ffd9fc8c53f75389a9fa8669a615b4336a71`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- autosuspend
- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml

---
### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
