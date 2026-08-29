From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-tiler: 9.4.2 -> 9.4.3
Date: Sat, 29 Aug 2026 01:35:46 +0000
Message-ID: <557575.patch.f8e4832ba812@nixpkgs.nixlore.dev>
In-Reply-To: <557575@nixpkgs.nixlore.dev>
References: <557575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557575/commits/f8e4832ba812bf2baab0b12a5ae1eac0ffaacc62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rio-tiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index 17533f362dda..551fc8ece514 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rio-tiler";
-  version = "9.4.2";
+  version = "9.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cogeotiff";
     repo = "rio-tiler";
     tag = finalAttrs.version;
-    hash = "sha256-Jt+agF/t6uLEiOBN/FVZfxrYsY2O8tieiRVzXYpOLVw=";
+    hash = "sha256-kv9I2vuZvRcSSqUSsyac4ts0XckPDKjEbppCMgu8Ils=";
   };
 
   build-system = [ hatchling ];
