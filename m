From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curated-tokenizers: fix build with gcc15
Date: Wed, 31 Dec 2025 12:00:54 +0000
Message-ID: <475567.c3702072249@nixpkgs.nixlore.dev>
In-Reply-To: <475567@nixpkgs.nixlore.dev>
References: <475567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475567#issuecomment-3702072249
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475567`
Commit: [`d8623588cbd64bf981cfe14dccdb818b7694a3a0`](https://github.com/NixOS/nixpkgs/commit/d8623588cbd64bf981cfe14dccdb818b7694a3a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8623588cbd64bf981cfe14dccdb818b7694a3a0..pull/475567/head))
Merge: [`a0d9696f717cba0f9e3505d538cee548cfb7252f`](https://github.com/NixOS/nixpkgs/commit/a0d9696f717cba0f9e3505d538cee548cfb7252f)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/20617952315

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- alpaca
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist

  :white_check_mark: 8 packages built:

- python313Packages.curated-tokenizers
- python313Packages.curated-tokenizers.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python314Packages.curated-tokenizers
- python314Packages.curated-tokenizers.dist
- python314Packages.curated-transformers
- python314Packages.curated-transformers.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- alpaca

  :white_check_mark: 12 packages built:

- python313Packages.curated-tokenizers
- python313Packages.curated-tokenizers.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python314Packages.curated-tokenizers
- python314Packages.curated-tokenizers.dist
- python314Packages.curated-transformers
- python314Packages.curated-transformers.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python314Packages.curated-transformers
- python314Packages.curated-transformers.dist

  :white_check_mark: 4 packages built:

- python313Packages.curated-tokenizers
- python313Packages.curated-tokenizers.dist
- python314Packages.curated-tokenizers
- python314Packages.curated-tokenizers.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python314Packages.curated-transformers
- python314Packages.curated-transformers.dist

  :white_check_mark: 4 packages built:

- python313Packages.curated-tokenizers
- python313Packages.curated-tokenizers.dist
- python314Packages.curated-tokenizers
- python314Packages.curated-tokenizers.dist
