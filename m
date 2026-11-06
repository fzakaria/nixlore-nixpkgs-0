From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] snowflake-cli: add sarahec as maintainer
Date: Fri, 06 Nov 2026 16:16:23 +0000
Message-ID: <584076.patch.e2ca9e5be09f@nixpkgs.nixlore.dev>
In-Reply-To: <584076@nixpkgs.nixlore.dev>
References: <584076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584076/commits/e2ca9e5be09f7fbf45427343be57f0965042152c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index f7f6495c1888..2bcbf8329b18 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -186,7 +186,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://docs.snowflake.com/en/developer-guide/snowflake-cli-v2/index";
     description = "Command-line tool explicitly designed for developer-centric workloads in addition to SQL operations";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ vtimofeenko ];
+    maintainers = with lib.maintainers; [
+      sarahec
+      vtimofeenko
+    ];
     mainProgram = "snow";
   };
 })
