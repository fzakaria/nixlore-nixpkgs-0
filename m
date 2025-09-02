From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tremc: remove with lib
Date: Tue, 02 Sep 2025 00:44:38 +0000
Message-ID: <439386.patch.ce9ae91eaab2@nixpkgs.nixlore.dev>
In-Reply-To: <439386@nixpkgs.nixlore.dev>
References: <439386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439386/commits/ce9ae91eaab28c26fb36cd84d595830d8039a9c0
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tremc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tremc/package.nix b/pkgs/by-name/tr/tremc/package.nix
index 828b8393f706..f1164ecd805b 100644
--- a/pkgs/by-name/tr/tremc/package.nix
+++ b/pkgs/by-name/tr/tremc/package.nix
@@ -42,11 +42,11 @@ python3Packages.buildPythonApplication {
     }"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Curses interface for transmission";
     mainProgram = "tremc";
     homepage = "https://github.com/tremc/tremc";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kashw2 ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kashw2 ];
   };
 }
