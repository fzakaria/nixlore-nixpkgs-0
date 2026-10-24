From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odsgenerator: 1.16.0 -> 1.17.0
Date: Sat, 24 Oct 2026 06:54:22 +0000
Message-ID: <578185.patch.cb423dc50db0@nixpkgs.nixlore.dev>
In-Reply-To: <578185@nixpkgs.nixlore.dev>
References: <578185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578185/commits/cb423dc50db0633987b1a327d4581c9f7ce9bf37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odsgenerator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odsgenerator/default.nix b/pkgs/development/python-modules/odsgenerator/default.nix
index 5e6f3aa3e7b3..402b7bae81f1 100644
--- a/pkgs/development/python-modules/odsgenerator/default.nix
+++ b/pkgs/development/python-modules/odsgenerator/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odsgenerator";
-  version = "1.16.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odsgenerator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yeLG84lK3inZvE934hzjAZ+155PGST5qNXUhzIh3UDg=";
+    hash = "sha256-+EwjZG2hSXBVApjrGdd1Pja/w6ny15Vqud2nya+ei5g=";
   };
 
   build-system = [ uv-build ];
