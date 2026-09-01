From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31
Date: Tue, 01 Sep 2026 07:29:39 +0000
Message-ID: <558705.patch.48f59ed603f3@nixpkgs.nixlore.dev>
In-Reply-To: <558705@nixpkgs.nixlore.dev>
References: <558705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558705/commits/48f59ed603f3fd4382024db1d5316619db05685a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra/extensions/ghidra-firmware-utils/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
index 3f46b2a650b0..b60e82a5a987 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "ghidra-firmware-utils";
-  version = "2026.01.14";
+  version = "2026.08.31";
 
   src = fetchFromGitHub {
     owner = "al3xtjames";
     repo = "ghidra-firmware-utils";
     rev = finalAttrs.version;
-    hash = "sha256-FEjcqsisMvmNCQikon/3EEkLEtgKmGRBl/WwZebP+/A=";
+    hash = "sha256-M2GC2LHitZ9kJ5lOMb8koi4sxXGwXn119KXNb9BYArA=";
   };
 
   meta = {
