From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.googletrans: Remove changelog URL from googletrans metadata
Date: Tue, 28 Apr 2026 07:45:19 +0000
Message-ID: <514345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514345
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not provide a reliable changelog source for all versions.
It was exceptionally done for [release 4.0.0](https://github.com/ssut/py-googletrans/releases/tag/v4.0.0) but no other since.

Fixes 404 in changelog URL reported in #514132

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514345
base-commit: d5a81777eaf58f0503cc8e52c65631c5f834588c
