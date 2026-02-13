From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] playwright-cli: init at 0.1.0
Date: Fri, 13 Feb 2026 21:28:34 +0000
Message-ID: <490227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490227
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Microsoft Playwright CLI (playwright-cli) as a Node package.

Notes:
- This packages the last functional upstream tag (v0.1.0). Newer tags intentionally exit with a deprecation message, so skipBulkUpdate is set.
- Browser binaries are not bundled; run `playwright-cli install-browser` at runtime as needed.

Tested:
- `nix run .#playwright-cli -- --help`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490227
base-commit: 43b8d48323b5b2a60f1bb735f3207d4973362bdd
