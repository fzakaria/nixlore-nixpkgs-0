From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsv: 23.0.1 -> 25.0.0
Date: Sat, 17 Oct 2026 02:58:17 +0000
Message-ID: <575100.patch.2211edf00d82@nixpkgs.nixlore.dev>
In-Reply-To: <575100@nixpkgs.nixlore.dev>
References: <575100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575100/commits/2211edf00d825b32f2fb83885f0e8d5a6abbbed8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
index 431594dd7af4..bc7aabf11299 100644
--- a/pkgs/by-name/qs/qsv/package.nix
+++ b/pkgs/by-name/qs/qsv/package.nix
@@ -33,7 +33,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qsv";
-  version = "23.0.1";
+  version = "25.0.0";
 
   inherit buildFeatures;
 
@@ -41,10 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dathere";
     repo = "qsv";
     rev = finalAttrs.version;
-    hash = "sha256-lWyJOKVKg94TWBoRWu7nnhUM3so2Vg0iICkCnNxqiaI=";
+    hash = "sha256-+2Swn7Mjttsuiub7ckGXnCmB+3DWT8WPddSFt9m7J70=";
   };
 
-  cargoHash = "sha256-x/APHiuSWEvzChVGLogjDvxrhYDL7q6Ujb5TrETV+qc=";
+  cargoHash = "sha256-/fdcO46TlAbiuQawPuX9W7PD+TFYwWSZIl4/ofIU3z0=";
 
   buildInputs = [
     file
