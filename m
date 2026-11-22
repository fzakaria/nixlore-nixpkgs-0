From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fut: 3.3.9 -> 3.3.10
Date: Sun, 22 Nov 2026 18:50:00 +0000
Message-ID: <591814.patch.e55bad2cf030@nixpkgs.nixlore.dev>
In-Reply-To: <591814@nixpkgs.nixlore.dev>
References: <591814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591814/commits/e55bad2cf030e559430c1174d73659055ddd3d09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fut/package.nix b/pkgs/by-name/fu/fut/package.nix
index b76209ee71df..3bf6252f99ce 100644
--- a/pkgs/by-name/fu/fut/package.nix
+++ b/pkgs/by-name/fu/fut/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fut";
-  version = "3.3.9";
+  version = "3.3.10";
 
   src = fetchFromGitHub {
     owner = "fusionlanguage";
     repo = "fut";
     tag = "fut-${finalAttrs.version}";
-    hash = "sha256-NYTzUluj5EvYQlmQcmdfCdYCkaGSORui3+1aSt0qnSM=";
+    hash = "sha256-C815epMJ3bgDR4Mb0/pSjBUu9z47J6oCBQTRT0ESgBA=";
   };
 
   buildPhase = ''
