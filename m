From: "maxicode2" <65052855+maxicode2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applesauce: 0.5.19 -> 0.5.20
Date: Sun, 19 Oct 2025 04:36:34 +0000
Message-ID: <453422.patch.315b2a459304@nixpkgs.nixlore.dev>
In-Reply-To: <453422@nixpkgs.nixlore.dev>
References: <453422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453422/commits/315b2a459304e804927575b86bc6087da51b3623
X-GitHub-Login: maxicode2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/applesauce/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
index 0351a00a2919..ea721fe91a14 100644
--- a/pkgs/by-name/ap/applesauce/package.nix
+++ b/pkgs/by-name/ap/applesauce/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "applesauce";
-  version = "0.5.19";
+  version = "0.5.20";
 
   src = fetchFromGitHub {
     owner = "Dr-Emann";
     repo = "applesauce";
     tag = "applesauce-cli-v${finalAttrs.version}";
-    hash = "sha256-OJZOB7h3qFkaCaPi+EJxIFX8q/Q38vtI0CmDK4PMD1g=";
+    hash = "sha256-KiivMFp772x/rFHh9PpDBjCxxC/6n6+KyAaZTmhnZV0=";
   };
 
-  cargoHash = "sha256-gQQpvS2LtlDBXjTqQvSUCXv5UCiQm1kiS/yPcG5KGxY=";
+  cargoHash = "sha256-WyDHp34NQi3/OotM4+4/d4ySOSYg+PDDmnLUn5R9yaU=";
 
   meta = {
     description = "Transparent compression for Apple File System Compression (AFSC)";
