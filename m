From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beeper: 4.3.73 -> 4.3.89
Date: Tue, 08 Sep 2026 23:53:17 +0000
Message-ID: <561459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561459
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auto-updater rewrote versions and hashes correctly but verification failed: upstream renamed a minified parameter in the update-check wrapper (r to t), so the literal substituteInPlace no longer matched.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561459
base-commit: 9bf09aa7f9d8d3171b70921e339bf3c85aac76af
