From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgl: 0.18.0 -> 0.19.0
Date: Thu, 26 Nov 2026 21:37:25 +0000
Message-ID: <593861.patch.808fc739dbda@nixpkgs.nixlore.dev>
In-Reply-To: <593861@nixpkgs.nixlore.dev>
References: <593861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593861/commits/808fc739dbdaa55978549c20241bcdb309e92876
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
index c584d0b2d64c..c7cff49828fa 100644
--- a/pkgs/by-name/rg/rgl/package.nix
+++ b/pkgs/by-name/rg/rgl/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgl";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "ink0rr";
     repo = "rgl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UBr6yv6fDa3DhPYY/RGkCcjT15UnGa5cDJBUsCkeRjw=";
+    hash = "sha256-A6sJqn1wtBHU7JD4WOcgLytNN3HdTpC435hwfMS84hU=";
   };
 
-  cargoHash = "sha256-6qjk6f7mclRI1X91JNlKCWonSANb2R757r5/MBPRmRA=";
+  cargoHash = "sha256-izqx1FXeGQxkoVGGnQ9RxEa56w9jh0hnBgiepkYpIFw=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
