From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-signing-helper: 1.8.5 -> 1.8.6
Date: Mon, 16 Nov 2026 21:51:13 +0000
Message-ID: <589192.patch.1468b9e280f8@nixpkgs.nixlore.dev>
In-Reply-To: <589192@nixpkgs.nixlore.dev>
References: <589192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589192/commits/1468b9e280f8c6d728de0e44adeb0952e12c03c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-signing-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
index 625a934b73cc..b778ad51107b 100644
--- a/pkgs/by-name/aw/aws-signing-helper/package.nix
+++ b/pkgs/by-name/aw/aws-signing-helper/package.nix
@@ -6,15 +6,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-signing-helper";
-  version = "1.8.5";
+  version = "1.8.6";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "rolesanywhere-credential-helper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XLQEGHM7cKm3n9pQdyzGWXN9Wre2DZyXZWuwa4CcU7E=";
+    hash = "sha256-agO/Kj2gZa3zECHK1mN+GlGi47f6b7oBeifwm1WAst0=";
   };
-  vendorHash = "sha256-HLqId+mb+UbiX9M4xpCoDv257qKHUOuc6037WameY7Y=";
+  vendorHash = "sha256-55S1fSaG+O2FKVS18ibOdWjbAyvFZ9M0a/S4xEqTn34=";
 
   checkPhase = ''
     runHook preCheck
