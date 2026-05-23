From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 12:41:42 +0000
Message-ID: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User mount units needs (u)mount to have its suid
bit set in order to work.

fixes #523343

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523349
base-commit: b0f921c994f1c7cd50f425e837175872dc0813d7
