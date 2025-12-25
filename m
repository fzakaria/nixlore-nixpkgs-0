From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfold: 2025.9.0 -> 2025.12.0
Date: Thu, 25 Dec 2025 19:14:01 +0000
Message-ID: <474178.patch.b483c643fc9f@nixpkgs.nixlore.dev>
In-Reply-To: <474178@nixpkgs.nixlore.dev>
References: <474178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474178/commits/b483c643fc9f91ff58782a90625d54371ae72738
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfold/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index bf62e0f6d280..40f807eb231d 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gfold";
-  version = "2025.9.0";
+  version = "2025.12.0";
 
   src = fetchFromGitHub {
     owner = "nickgerace";
     repo = "gfold";
     tag = finalAttrs.version;
-    hash = "sha256-sPvhZaDGInXH2PT8fg28m7wyDZiIE4fFScNO8WIjV9s=";
+    hash = "sha256-lqDKPIWvwu60S6miSQ3TvHxhI9xuiN8VwmEz670UR78=";
   };
 
-  cargoHash = "sha256-pbIE8QXY8lYsDGdmGVsOPesVTaHRjDBSd7ihQhN2XrI=";
+  cargoHash = "sha256-g4keAwNMPmhthbKF8uiPcciOVa1gUe1bDsvWtKc/M5I=";
 
   nativeBuildInputs = [ mold ];
 
