From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biff: 0.1.0 -> 0.1.1
Date: Tue, 11 Nov 2025 14:40:56 +0000
Message-ID: <460676.patch.a2bcca08572e@nixpkgs.nixlore.dev>
In-Reply-To: <460676@nixpkgs.nixlore.dev>
References: <460676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460676/commits/a2bcca08572eb8da3987e55566d7bd903a42c009
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biff/package.nix b/pkgs/by-name/bi/biff/package.nix
index 496db4a2298d..422d74d9c7cc 100644
--- a/pkgs/by-name/bi/biff/package.nix
+++ b/pkgs/by-name/bi/biff/package.nix
@@ -8,18 +8,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biff";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "BurntSushi";
     repo = "biff";
     tag = finalAttrs.version;
-    hash = "sha256-SkrPn6reekoJkKsMH2pB1FtYwObUcmA2W0wVvkbzTEE=";
+    hash = "sha256-7KkzmaWbUHrLUd7lADJLPLSeE/RYJvVAEL+FcE5KIhY=";
   };
 
   buildFeatures = lib.optional withLocaleSupport "locale";
 
-  cargoHash = "sha256-x8nieQ1X5BLDTjYh67ApWDoS6chLy2DYAehgnPnhrVk=";
+  cargoHash = "sha256-pGY1KDcsBz5J/mf4c8zDVbivgzfimSy8ruNoa+Pn9p8=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
