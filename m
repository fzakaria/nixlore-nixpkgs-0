From: "yasunori0418" <yasunori.kirin0418@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sara: init at 0.9.2
Date: Tue, 28 Jul 2026 16:05:00 +0000
Message-ID: <546742.patch.fe0b19af162a@nixpkgs.nixlore.dev>
In-Reply-To: <546742@nixpkgs.nixlore.dev>
References: <546742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546742/commits/fe0b19af162a8aff01b513e88887b471be8bae77
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SARA manages architecture documents and requirements as an interconnected
knowledge graph, using plain Markdown files with YAML frontmatter as the
single source of truth for traceability between requirements, design and
implementation.

The repository is a Cargo workspace tagging sara-cli and sara-core
separately; this packages the CLI, which provides the sara binary.

https://github.com/cledouarec/sara/blob/sara-cli-v0.9.2/sara-cli/CHANGELOG.md

Assisted-by: Claude Code (Opus 5)
---
[nixlore: this commit changes 53592 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/fe0b19af162a8aff01b513e88887b471be8bae77.patch
