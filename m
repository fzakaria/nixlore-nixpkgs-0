From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] mvfst: 2025.09.15.00 -> 2025.10.13.00
Date: Tue, 14 Oct 2025 20:04:26 +0000
Message-ID: <452043.patch.fc4e18e3782d@nixpkgs.nixlore.dev>
In-Reply-To: <452043@nixpkgs.nixlore.dev>
References: <452043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452043/commits/fc4e18e3782d664611e21e162cbfd9a35f4568c0
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/mvfst/compare/v2025.09.15.00...v2025.10.13.00
---
 pkgs/by-name/mv/mvfst/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index 01a9af81b1c8..65952f295588 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2025.09.15.00";
+  version = "2025.10.13.00";
 
   outputs = [
     "bin"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZgzqkR72xtO5VVd2cyMM3vSsUWdW6HEvu9T1sM+cPi8=";
+    hash = "sha256-bsg+Zqv+aEDH6r6lZazCG25Wj2zG/VSgpmEOKrb44/k=";
   };
 
   patches = [
@@ -126,6 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
       ris
       emily
       techknowlogick
+      lf-
     ];
   };
 })
