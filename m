From: "tlehman" <tlehman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qmd: init at 0-unstable-2026-01-28
Date: Thu, 29 Jan 2026 01:09:21 +0000
Message-ID: <484930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484930
X-GitHub-Login: tlehman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
  - Add qmd, an on-device search engine for markdown notes and knowledge bases
  - Combines BM25 full-text search, vector semantic search, and LLM reranking
  - New package, new maintainer

## Disclaimer
- I am not Tobi Lütke, CEO of Shopify, I am a different Tobi L.

## Things done
  - Built on platform:
    - [x] aarch64-darwin
  - Tested:
    - [x] Package tests at `passthru.tests`
  - [x] Tested basic functionality of all binary files
  - [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484930
base-commit: 960c0cddafa097321ce7e50905aeea2ee293f301
