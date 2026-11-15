From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxel: 2.9.9 -> 3.0.1
Date: Sun, 15 Nov 2026 23:04:30 +0000
Message-ID: <588789.patch.c648cf642672@nixpkgs.nixlore.dev>
In-Reply-To: <588789@nixpkgs.nixlore.dev>
References: <588789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588789/commits/c648cf642672689bce0382a0c7bf1b010bd74c07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyxel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
index ba36d7bf1303..19111a334687 100644
--- a/pkgs/by-name/py/pyxel/package.nix
+++ b/pkgs/by-name/py/pyxel/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyxel";
-  version = "2.9.9";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kitao";
     repo = "pyxel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rz29OHlrAP+OPxMlYwyGdVMLDt7bFtVTcTh8PA3V6WI=";
+    hash = "sha256-jMpCfam23zK7qdj8sdYH5V82GY7A8l6DSVJmJRkuhlM=";
   };
 
   cargoRoot = "crates";
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       version
       cargoRoot
       ;
-    hash = "sha256-IBjnYZ9H0KImX1Lf21F0j0dB++fXo4vt+wzQ4EDUI+g=";
+    hash = "sha256-T+AtF9HHJGiA01eVWVlkiTwuipSJV6nTaNkmQvPNfMg=";
   };
 
   buildAndTestSubdir = "python";
