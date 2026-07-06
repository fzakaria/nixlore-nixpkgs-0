From: "Stephan" <stephan.siegl@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vorta: add stephsi to vorta package maintainers
Date: Mon, 06 Jul 2026 14:39:30 +0000
Message-ID: <538979.patch.deedb363b39d@nixpkgs.nixlore.dev>
In-Reply-To: <538979@nixpkgs.nixlore.dev>
References: <538979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538979/commits/deedb363b39d425727c9257edc1b12edd329276c
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vorta/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/vorta/package.nix b/pkgs/by-name/vo/vorta/package.nix
index 726f583769ea..8bdb5653e1d7 100644
--- a/pkgs/by-name/vo/vorta/package.nix
+++ b/pkgs/by-name/vo/vorta/package.nix
@@ -99,7 +99,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Desktop Backup Client for Borg";
     homepage = "https://vorta.borgbase.com/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ma27 ];
+    maintainers = with lib.maintainers; [
+      ma27
+      stephsi
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "vorta";
   };
