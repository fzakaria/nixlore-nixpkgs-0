From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] vorta: add maintainer iedame
Date: Tue, 16 Sep 2025 23:29:57 +0000
Message-ID: <443599.patch.8cb59e50dea1@nixpkgs.nixlore.dev>
In-Reply-To: <443599@nixpkgs.nixlore.dev>
References: <443599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443599/commits/8cb59e50dea1d3b690462b403cd1f2d878a0cbe6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vorta/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/vorta/package.nix b/pkgs/by-name/vo/vorta/package.nix
index ac1911cbe607..1f21868cc963 100644
--- a/pkgs/by-name/vo/vorta/package.nix
+++ b/pkgs/by-name/vo/vorta/package.nix
@@ -100,7 +100,10 @@ python3Packages.buildPythonApplication rec {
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
