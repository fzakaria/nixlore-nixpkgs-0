From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] copilot-language-server: prune other platforms' copilot-sdk packages
Date: Fri, 13 Nov 2026 04:52:53 +0000
Message-ID: <587510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587510
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The per-platform packages under node_modules/@github are now named copilot-sdk-<platform>-<arch>, which the existing pattern no longer matches.

This change updates the pattern so the other platforms are not included. On aarch64-darwin this shrinks the output from 870M to 175M.

Assisted-by: pi (Claude Opus 5.5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587510
base-commit: 3a3f45227590335c910508cfa2e4da6cbe39dff8
