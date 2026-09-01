From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.dirsearch: 0.4.3 -> 0.5.0"
Date: Tue, 01 Sep 2026 04:52:39 +0000
Message-ID: <558670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558670
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#558553

- breaks darwin build
- self merge less than 2 hours after creation by committer @fabaff without reason
- pr by the maintainer (me) that does the same thing (and more) without breaking the build has been open for 3 weeks https://github.com/NixOS/nixpkgs/pull/552696
- i don't want to rebase my pr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558670
base-commit: c4d53e0cbbcf404101e174c9a71c9857484f5914
