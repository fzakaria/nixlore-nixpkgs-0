From: "vshulcz" <vshulcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deja-vu: init at 0.18.0
Date: Sun, 23 Aug 2026 18:04:20 +0000
Message-ID: <555813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555813
X-GitHub-Login: vshulcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deja indexes the session transcripts coding agents write to disk — Claude Code, Codex, Cursor, opencode, Zed and others, including sessions from before it was installed — and searches them from the command line or through an MCP server the agents can call. BM25 over local files, no model and no embeddings, credentials redacted as the index is built.

Homepage: https://github.com/vshulcz/deja-vu

Notes for review:

- The module has no third-party dependencies, so `vendorHash = null`.
- The source hash was produced by serialising the tag's tree to a NAR and taking its SHA-256, since I have no nix on this machine. The method was validated first by reproducing the hash nixpkgs already states for `gocryptfs` 2.6.1 from its own tag, so it should match what ofborg computes. If it does not, say so and I will fix it rather than guess again.
- `maintainers` is empty deliberately; happy to add an entry if the upstream author wants to be listed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555813
base-commit: 941ede61f9ab033fbf284f859af3b7f92562b85f
