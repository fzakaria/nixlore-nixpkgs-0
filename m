From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trevorspray: 2.3.1 -> 2.4.0
Date: Thu, 05 Feb 2026 02:23:08 +0000
Message-ID: <487105.patch.99524523f151@nixpkgs.nixlore.dev>
In-Reply-To: <487105@nixpkgs.nixlore.dev>
References: <487105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487105/commits/99524523f151feeb0c0d411c12a4668418428137
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trevorspray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trevorspray/package.nix b/pkgs/by-name/tr/trevorspray/package.nix
index 9b3e5efadf6b..15ac8725a687 100644
--- a/pkgs/by-name/tr/trevorspray/package.nix
+++ b/pkgs/by-name/tr/trevorspray/package.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "trevorspray";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2kprXyZUAe8lBV48mBpmkhBtOoxgrP/TOTdS3Kw2WTE=";
+    hash = "sha256-t6F86JzKLS6f+TN9iMUjqZJkS+ccNRsYa99Mdl2BYwQ=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
