From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyphotonfile: 0.2.1+ -> 0.2.1
Date: Fri, 22 Aug 2025 09:16:29 +0000
Message-ID: <435833.patch.84fb16fe4fe1@nixpkgs.nixlore.dev>
In-Reply-To: <435833@nixpkgs.nixlore.dev>
References: <435833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435833/commits/84fb16fe4fe1f07690feb405ee6d2b979409bbad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyphotonfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyphotonfile/default.nix b/pkgs/development/python-modules/pyphotonfile/default.nix
index 9cac35c226d0..775033c11570 100644
--- a/pkgs/development/python-modules/pyphotonfile/default.nix
+++ b/pkgs/development/python-modules/pyphotonfile/default.nix
@@ -6,7 +6,7 @@
   numpy,
 }:
 let
-  version = "0.2.1+";
+  version = "0.2.1";
 in
 buildPythonPackage {
   pname = "pyphotonfile";
@@ -22,7 +22,7 @@ buildPythonPackage {
     owner = "cab404";
     repo = "pyphotonfile";
     rev = "b7ee92a0071007bb1d6a5984262651beec26543d";
-    sha256 = "iB5ky4fPX8ZnvXlDpggqS/345k2x/mPC4cIgb9M0f/c=";
+    sha256 = "sha256-iB5ky4fPX8ZnvXlDpggqS/345k2x/mPC4cIgb9M0f/c=";
   };
 
   meta = with lib; {
