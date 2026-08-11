From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poliedros: 1.5.3 -> 2.0.0
Date: Tue, 11 Aug 2026 04:54:46 +0000
Message-ID: <551351.patch.e546703f35c0@nixpkgs.nixlore.dev>
In-Reply-To: <551351@nixpkgs.nixlore.dev>
References: <551351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551351/commits/e546703f35c08b0ce0cc499e908ec2e7a1d3fc35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poliedros/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
index 56ffe7f96b3d..2d4b92389d17 100644
--- a/pkgs/by-name/po/poliedros/package.nix
+++ b/pkgs/by-name/po/poliedros/package.nix
@@ -14,7 +14,7 @@
   nix-update-script,
 }:
 let
-  version = "1.5.3";
+  version = "2.0.0";
 in
 python3Packages.buildPythonApplication {
   pname = "poliedros";
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication {
     owner = "kriptolix";
     repo = "Poliedros";
     tag = "v${version}";
-    hash = "sha256-PZKmxy9Pc0bPCXUmSZL2ETuJbmN3pebMwak3fRuj9AU=";
+    hash = "sha256-3Q/IrYQjBOSLHgsdYzgbCMxS6MzX32Csx6DVDjvXy+c=";
   };
 
   nativeBuildInputs = [
