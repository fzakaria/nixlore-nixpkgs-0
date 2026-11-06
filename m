From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriatraces: 0.12.0 -> 0.13.0
Date: Fri, 06 Nov 2026 16:27:33 +0000
Message-ID: <584081.patch.d77d2e62e0c8@nixpkgs.nixlore.dev>
In-Reply-To: <584081@nixpkgs.nixlore.dev>
References: <584081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584081/commits/d77d2e62e0c8136c241643e5fed119e297305929
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/VictoriaMetrics/VictoriaTraces/releases/tag/v0.13.0
---
 pkgs/by-name/vi/victoriatraces/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/victoriatraces/package.nix b/pkgs/by-name/vi/victoriatraces/package.nix
index 1df8cf2d294b..5575b00afebf 100644
--- a/pkgs/by-name/vi/victoriatraces/package.nix
+++ b/pkgs/by-name/vi/victoriatraces/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
@@ -11,15 +11,15 @@
   withVtGen ? false,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "VictoriaTraces";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaTraces";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rl97K4Vy7Xkziopm1HVAPG+L58zsNO4YJN+3yhoSgkg=";
+    hash = "sha256-pID/hG3EqSkUtcTW4UuA0BeATxOLevsj6IT30Ux8Xx4=";
   };
 
   vendorHash = null;
