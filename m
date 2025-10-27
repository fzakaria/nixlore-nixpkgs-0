From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] expidus: use flutterPackages.v3_35
Date: Mon, 27 Oct 2025 02:16:35 +0000
Message-ID: <456062.patch.aa1250b5e9e4@nixpkgs.nixlore.dev>
In-Reply-To: <456062@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062/commits/aa1250b5e9e426c2d640cbdedd1b3908ca60d717
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/expidus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/expidus/default.nix b/pkgs/desktops/expidus/default.nix
index 2072455e2f6d..3506e1e51699 100644
--- a/pkgs/desktops/expidus/default.nix
+++ b/pkgs/desktops/expidus/default.nix
@@ -1,10 +1,10 @@
 { callPackage, flutterPackages }:
 {
   calculator = callPackage ./calculator {
-    flutter = flutterPackages.v3_24;
+    flutter = flutterPackages.v3_35;
   };
 
   file-manager = callPackage ./file-manager {
-    flutter = flutterPackages.v3_24;
+    flutter = flutterPackages.v3_35;
   };
 }
