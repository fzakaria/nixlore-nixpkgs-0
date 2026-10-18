From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upki: add cpu to pkg and module maintainers
Date: Sun, 18 Oct 2026 15:55:10 +0000
Message-ID: <575646.patch.466c00766a07@nixpkgs.nixlore.dev>
In-Reply-To: <575646@nixpkgs.nixlore.dev>
References: <575646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575646/commits/466c00766a077eb9ed60419e436c515b8cfcb8f8
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/upki.nix  | 5 ++++-
 pkgs/by-name/up/upki/package.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
index 9cad4913dffa..7c5c0bd777bc 100644
--- a/nixos/modules/programs/upki.nix
+++ b/nixos/modules/programs/upki.nix
@@ -101,6 +101,9 @@ in
   };
 
   meta = {
-    maintainers = [ lib.maintainers.skyesoss ];
+    maintainers = [
+      lib.maintainers.skyesoss
+      lib.maintainers.cpu
+    ];
   };
 }
diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index 587385fd14ed..1f8a81a24726 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -97,7 +97,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       lib.licenses.mit
       lib.licenses.asl20
     ];
-    maintainers = [ lib.maintainers.skyesoss ];
+    maintainers = [
+      lib.maintainers.skyesoss
+      lib.maintainers.cpu
+    ];
     mainProgram = "upki";
     pkgConfigModules = [
       "upki"
