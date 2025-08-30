From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "stdenv: Add CPE fields to meta"
Date: Sat, 30 Aug 2025 06:29:55 +0000
Message-ID: <438527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438527
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#409797

Causes massive amounts of warning spam on any nixpkgs evaluation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438527
base-commit: e06448c5193e21449a9ec2b81105756367f1195d
