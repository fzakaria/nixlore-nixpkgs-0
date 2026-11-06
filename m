From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.snowflake-core: add sarahec as maintainer
Date: Fri, 06 Nov 2026 16:16:25 +0000
Message-ID: <584076.patch.dd4586c42d59@nixpkgs.nixlore.dev>
In-Reply-To: <584076@nixpkgs.nixlore.dev>
References: <584076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584076/commits/dd4586c42d59f933306848a00d2a1e22cef3827f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snowflake-core/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
index e7c0abb55491..50c55af79985 100644
--- a/pkgs/development/python-modules/snowflake-core/default.nix
+++ b/pkgs/development/python-modules/snowflake-core/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage rec {
     description = "Subpackage providing Python access to Snowflake entity metadata";
     homepage = "https://pypi.org/project/snowflake.core";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.vtimofeenko ];
+    maintainers = with lib.maintainers; [
+      sarahec
+      vtimofeenko
+    ];
   };
 }
