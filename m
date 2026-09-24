From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher-unwrapped: 5.6.0 -> 6.0.0
Date: Thu, 24 Sep 2026 12:01:31 +0000
Message-ID: <566490.patch.bb9b5e2e1a1d@nixpkgs.nixlore.dev>
In-Reply-To: <566490@nixpkgs.nixlore.dev>
References: <566490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566490/commits/bb9b5e2e1a1da2ab4bb8ba2959158e39891a9102
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 7a55fa624702..94a239b01835 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -30,7 +30,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pandora-launcher-unwrapped";
-  version = "5.6.0";
+  version = "6.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Moulberry";
     repo = "PandoraLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f6DYLWcLa55eh4HbrBYRTPFpqlDOZgjUjsqyrGfuDyQ=";
+    hash = "sha256-kSWlvcGQ77hHgUnBEWZ1nSLVCKJPIXO51jEWQHwnL+E=";
   };
 
   # Currently the client id is hardcoded and must be patched like this.
