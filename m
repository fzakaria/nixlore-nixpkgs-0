From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matrix-synapse-unwrapped: restrict to linux
Date: Sun, 17 Aug 2025 01:00:42 +0000
Message-ID: <434352.patch.260fae4daa43@nixpkgs.nixlore.dev>
In-Reply-To: <434352@nixpkgs.nixlore.dev>
References: <434352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434352/commits/260fae4daa432b96359b9d6794786278f89de478
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the only platform we and upstream test for.
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index cfd8522dc67d..7b29a8490732 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -165,5 +165,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ sumnerevans ];
     teams = [ lib.teams.matrix ];
+    platforms = lib.platforms.linux;
   };
 }
