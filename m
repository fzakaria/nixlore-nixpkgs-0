From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Reapply "{ci,workflows}: allow multiple blocking reviews"
Date: Sun, 03 May 2026 17:29:19 +0000
Message-ID: <516161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516161
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#516160

I made a couple of changes, but the real problem we ran into was simple: the GitHub apps weren't installed! Now they are.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516161
base-commit: 9c209ebe55fc23d825aa8386df3b57f659afe44c
