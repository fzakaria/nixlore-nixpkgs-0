From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] haskellPackages: clean up overrides for failing / broken packages
Date: Sun, 19 Apr 2026 21:09:46 +0000
Message-ID: <511554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511554
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked for overrides in `configuration-common.nix` whose package doesn't build (anymore). This PR cleans up most of them. See commentary in the commit messages for details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511554
base-commit: b30db24642b0c3871c1ab00fbde91c0f71742b04
