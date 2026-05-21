From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP/Test: fix kotlin-interactive-shell build for Maven 3.9.16
Date: Thu, 21 May 2026 23:15:02 +0000
Message-ID: <522831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522831
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an experiment that updates the `mvnHash` for ~~`fop` and~~ `kotlin-interactive-shell` to work with the updated `maven` package for release 3.9.16.

This PR adds ~~two~~ one commit on top of PR #497416 

~~Update: I also cherry-picked 0a4c158427a9f0ff08d6bb46d9d133be1093ae84~~ (That commit was merged and now this PR is rebased)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522831
base-commit: d6884debd31187ee70acb51e6806c4fb3f497a0e
