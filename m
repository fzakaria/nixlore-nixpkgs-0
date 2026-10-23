From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agdaPackages: enable parallel builds on supported versions
Date: Fri, 23 Oct 2026 14:17:41 +0000
Message-ID: <577892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577892
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Mikan and the [upcoming Agda 2.9.0 release](https://github.com/agda/agda/releases/#release-v2.9.0-rc1) support parallel builds with `-j`.

Doesn't cause any rebuilds. Tested with Mikan.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577892
base-commit: 0b418f6629d0852241a0634e32a508f14d6fb929
