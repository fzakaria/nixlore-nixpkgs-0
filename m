From: "PhilipJohnBasile" <PhilipJohnBasile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Tue, 21 Oct 2025 04:28:52 +0000
Message-ID: <454087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087
X-GitHub-Login: PhilipJohnBasile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description:**

High-performance embeddable vector database with HNSW indexing, hybrid search, and comprehensive RAG toolkit.

**Features:**
- HNSW vector indexing
- Dense and sparse vector search
- Hybrid search with BM25
- Multi-language bindings (Rust, Python, JavaScript)
- Production-ready server mode

**Links:**
- Homepage: https://github.com/PhilipJohnBasile/vecstore
- Release: https://github.com/PhilipJohnBasile/vecstore/releases/tag/v1.0.0
- docs.rs: https://docs.rs/vecstore

**Testing:**
```bash
nix-build -A vecstore
./result/bin/vecstore-server --help
```

---
*Automated submission from GitHub Actions*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454087
base-commit: 98132713e90246fed837ddb78f0bd1463d035811
