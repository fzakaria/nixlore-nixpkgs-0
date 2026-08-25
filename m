From: "Sh0rtRound-wq" <Sh0rtRound-wq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Tue, 25 Aug 2026 18:42:47 +0000
Message-ID: <556487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556487
X-GitHub-Login: Sh0rtRound-wq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds nix-easy-search, a fast NixOS package search CLI that queries the official package index directly and displays clean, human-readable output. The command is nes.

    Zero external dependencies (pure stdlib Go)
    Caches package index locally at ~/.cache/nes/

Usage: nes [flags] <search_term>
-channel string
Channel: unstable, 25.05, 24.11 (default "unstable")
-json
Output JSON
-n int
Max results (default 50)
-offline
Skip update check
-update
Force re-download of package index

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556487
base-commit: 2cbbdd28ae6aec8dafbe7e00bf452efb21c6db64
