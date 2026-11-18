From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-09-21 -> 2026.1.0-unstable-2026-11-15
Date: Wed, 18 Nov 2026 09:29:55 +0000
Message-ID: <589845.patch.e71769d7a39e@nixpkgs.nixlore.dev>
In-Reply-To: <589845@nixpkgs.nixlore.dev>
References: <589845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589845/commits/e71769d7a39e161c7b8ae1a2bfbc900b3b9e01ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index d066941a0d38..940520720062 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-09-21";
+  version = "2026.1.0-unstable-2026-11-15";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "043bfc1be415962151217709a101422404ea36a6";
-    hash = "sha256-VS6Kt5EA+TNoQ/NzVFHMoBhOoopDZafZ3MqaJQyI3MU=";
+    rev = "1e78d0a9980c2c771a3fc44e8a9f592df1e64362";
+    hash = "sha256-KcRTi4W0XhWoWZvffyyII0uRumWwquqph1YyMC30t4g=";
   };
 
   aruco = callPackage ./aruco.nix { };
