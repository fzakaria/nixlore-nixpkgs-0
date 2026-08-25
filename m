From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "scx.rustscheds: 1.1.2 -> 1.1.3"
Date: Tue, 25 Aug 2026 02:25:37 +0000
Message-ID: <556288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556288
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#554706

`scx_lavd` is broken. See

- #555996
- https://github.com/sched-ext/scx/issues/3750

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556288
base-commit: 45ea8cdf91fa197d6144e584eca4d49a5c6d19f2
