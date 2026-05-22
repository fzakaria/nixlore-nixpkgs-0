From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgl: 0.17.0 -> 0.18.0
Date: Fri, 22 May 2026 18:50:27 +0000
Message-ID: <523116.patch.72589a5689b9@nixpkgs.nixlore.dev>
In-Reply-To: <523116@nixpkgs.nixlore.dev>
References: <523116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523116/commits/72589a5689b9177f2570e908c59fbe2f5d9a8c27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
index ead2adb11887..c584d0b2d64c 100644
--- a/pkgs/by-name/rg/rgl/package.nix
+++ b/pkgs/by-name/rg/rgl/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgl";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "ink0rr";
     repo = "rgl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kucD1FosCV2dxhLzxpOv/HvsqddH3NiAEVkqGTWTmGE=";
+    hash = "sha256-UBr6yv6fDa3DhPYY/RGkCcjT15UnGa5cDJBUsCkeRjw=";
   };
 
-  cargoHash = "sha256-/BeT18tIucgq1b5js+7QX0d1OyF5drNWMAFtv+g/XtM=";
+  cargoHash = "sha256-6qjk6f7mclRI1X91JNlKCWonSANb2R757r5/MBPRmRA=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
