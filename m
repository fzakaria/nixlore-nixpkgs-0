From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scipopt-papilo: 2.4.2 -> 2.4.3
Date: Mon, 21 Jul 2025 21:04:17 +0000
Message-ID: <427250.patch.34be3edbde63@nixpkgs.nixlore.dev>
In-Reply-To: <427250@nixpkgs.nixlore.dev>
References: <427250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427250/commits/34be3edbde63b1871fbcf338e5c4324e60212f91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-papilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
index 6480be33f27a..7564fcd56603 100644
--- a/pkgs/by-name/sc/scipopt-papilo/package.nix
+++ b/pkgs/by-name/sc/scipopt-papilo/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-papilo";
-  version = "2.4.2";
+  version = "2.4.3";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
   scipVersion = "9.2.2";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "scipopt";
     repo = "papilo";
     tag = "v${version}";
-    hash = "sha256-/1AsAesUh/5YXeCU2OYopoG3SXAwAecPD88QvGkb2bY=";
+    hash = "sha256-SsRAwidqvisoDODBLRatVWFw7wGeLUavmPXSlPmD7d8=";
   };
 
   nativeBuildInputs = [ cmake ];
