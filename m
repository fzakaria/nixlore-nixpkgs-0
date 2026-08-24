From: "Sh0rtRound-wq" <Sh0rtRound-wq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-easy-search: init at v1.0.0
Date: Mon, 24 Aug 2026 23:07:16 +0000
Message-ID: <556245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556245
X-GitHub-Login: Sh0rtRound-wq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds nix-easy-search, a fast NixOS package search CLI that queries the official package index directly and displays clean, human-readable output. The command is `nes`.

- Zero external dependencies (pure stdlib Go)
- Caches package index locally at ~/.cache/nes/

Usage: nes [flags] <term>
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556245
base-commit: 1017a14853cae41ec9ec0e19e5a3c890cfe79e97
