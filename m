From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] angie: remove stale knownVulnerabilities warning
Date: Wed, 26 Aug 2026 17:11:15 +0000
Message-ID: <556784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556784
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #548875 to release-26.05. Removes the now-stale knownVulnerabilities marker from angie: the 1.12.1 security bump already landed on this branch, and angie now has an active co-maintainer, so the warning falsely blocks angie builds on stable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556784
base-commit: 062346a6d85bc4b49dfaa61c986e9c5be21217d1
