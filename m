From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offpunk: 2.7.1 -> 2.8
Date: Thu, 20 Nov 2025 00:15:12 +0000
Message-ID: <463328.patch.dbed87f13205@nixpkgs.nixlore.dev>
In-Reply-To: <463328@nixpkgs.nixlore.dev>
References: <463328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463328/commits/dbed87f13205774b58b7933d6217441272dc4bdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offpunk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index c827ff42c7f8..462acbcc275e 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -14,7 +14,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "offpunk";
-  version = "2.7.1";
+  version = "2.8";
   pyproject = true;
 
   disabled = python3Packages.pythonOlder "3.7";
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     owner = "~lioploum";
     repo = "offpunk";
     rev = "v${version}";
-    hash = "sha256-+Mbe1VLeF8Adf7bgVnbzvcWdPB4PXakCD9gO35jAYBY=";
+    hash = "sha256-s/pEN7n/g9o8a/hYTC39PgbBLyCUwN5LIggqUSMKRS4=";
   };
 
   build-system = with python3Packages; [ hatchling ];
