From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] vorta: add maintainer iedame
Date: Fri, 26 Sep 2025 00:11:06 +0000
Message-ID: <446194.patch.d1ceccfd2dbe@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/d1ceccfd2dbe137ca5d479b58dc05863b34a7268
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cb59e50dea1d3b690462b403cd1f2d878a0cbe6)
---
 pkgs/applications/backup/vorta/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
index 0944414492b7..e1eaeeb34932 100644
--- a/pkgs/applications/backup/vorta/default.nix
+++ b/pkgs/applications/backup/vorta/default.nix
@@ -103,7 +103,10 @@ python3Packages.buildPythonApplication rec {
     description = "Desktop Backup Client for Borg";
     homepage = "https://vorta.borgbase.com/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ma27 ];
+    maintainers = with lib.maintainers; [
+      ma27
+      iedame
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "vorta";
   };
