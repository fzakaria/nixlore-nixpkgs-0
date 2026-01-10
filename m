From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blowfish-tools: 1.10.0 -> 1.13.1
Date: Sat, 10 Jan 2026 03:52:54 +0000
Message-ID: <478623.patch.bf3fcbe60b75@nixpkgs.nixlore.dev>
In-Reply-To: <478623@nixpkgs.nixlore.dev>
References: <478623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478623/commits/bf3fcbe60b759375eba80bc521e963fec14156d8
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blowfish-tools/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
index d8ab233e56cb..2d2a556c9cac 100644
--- a/pkgs/by-name/bl/blowfish-tools/package.nix
+++ b/pkgs/by-name/bl/blowfish-tools/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "blowfish-tools";
-  version = "1.10.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "nunocoracao";
     repo = "blowfish-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-90EKsRKOO2Hb64Wy3TlwzlPU2K8AAlSxc17ek5ZLoG0=";
+    hash = "sha256-QCc/T4SWifVGeN7YpH0YJTZZw+OMC9QapSEmGX5acSQ=";
   };
 
   dontNpmBuild = true;
@@ -30,7 +30,10 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://blowfish.page";
     changelog = "https://github.com/nunocoracao/blowfish-tools/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eripa ];
+    maintainers = with lib.maintainers; [
+      eripa
+      thattemperature
+    ];
     mainProgram = "blowfish-tools";
   };
 })
