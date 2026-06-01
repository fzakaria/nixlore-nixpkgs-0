From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regname: 0.1.0 -> 0.2.0
Date: Mon, 01 Jun 2026 05:58:04 +0000
Message-ID: <526630.patch.44da25b281d6@nixpkgs.nixlore.dev>
In-Reply-To: <526630@nixpkgs.nixlore.dev>
References: <526630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526630/commits/44da25b281d65821477f2afc83b11b2fcf702263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regname/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regname/package.nix b/pkgs/by-name/re/regname/package.nix
index 77c74957a9a9..d40ca5c64495 100644
--- a/pkgs/by-name/re/regname/package.nix
+++ b/pkgs/by-name/re/regname/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "regname";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "linkdd";
     repo = "regname";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zKsWEjFMTFibzfZ2dEc+RN74Ih1jr9vJhOUU0gY1rYE=";
+    hash = "sha256-oa02AyZxbT2M4MxOCgWvy+4pTyy6WGONHS5U/l3haTA=";
   };
 
-  cargoHash = "sha256-6iRDUOXPDzlD11JEL4at+z3aWkhn/dECtl7y2/vGMwo=";
+  cargoHash = "sha256-waayV+1Tg3CmPM7mdMc4D0G2BOSk1Mw3ga0O+R3IrwU=";
 
   passthru.updateScript = nix-update-script { };
 
