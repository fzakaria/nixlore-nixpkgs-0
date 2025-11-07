From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sapling: 0.2.20240718-145624+f4e9df48 -> 0.2.20250521-115337+25ed6ac4
Date: Fri, 07 Nov 2025 22:09:13 +0000
Message-ID: <459586.patch.edfdc195ddac@nixpkgs.nixlore.dev>
In-Reply-To: <459586@nixpkgs.nixlore.dev>
References: <459586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459586/commits/edfdc195ddacc0ef8d3ef1a3934543f5ffd19c24
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #459551

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I3f79614811b654db41ac4d2db4bbf2cc6a6a6964
---
 pkgs/by-name/sa/sapling/Cargo.lock  | 8681 +++++++++++++++------------
 pkgs/by-name/sa/sapling/deps.json   |    5 -
 pkgs/by-name/sa/sapling/gen-deps.py |   69 -
 pkgs/by-name/sa/sapling/package.nix |   83 +-
 pkgs/by-name/sa/sapling/update.sh   |   98 +
 5 files changed, 5072 insertions(+), 3864 deletions(-)
 delete mode 100644 pkgs/by-name/sa/sapling/deps.json
 delete mode 100755 pkgs/by-name/sa/sapling/gen-deps.py
 create mode 100755 pkgs/by-name/sa/sapling/update.sh

[nixlore: this patch is 299755 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/sa/sapling/Cargo.lock b/pkgs/by-name/sa/sapling/Cargo.lock
diff --git a/pkgs/by-name/sa/sapling/deps.json b/pkgs/by-name/sa/sapling/deps.json
diff --git a/pkgs/by-name/sa/sapling/gen-deps.py b/pkgs/by-name/sa/sapling/gen-deps.py
diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
diff --git a/pkgs/by-name/sa/sapling/update.sh b/pkgs/by-name/sa/sapling/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/edfdc195ddacc0ef8d3ef1a3934543f5ffd19c24.patch
