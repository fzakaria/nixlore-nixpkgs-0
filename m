From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper-gui: 1.2.0 -> 1.2.1
Date: Mon, 07 Dec 2026 23:09:16 +0000
Message-ID: <598996.patch.5fb7398329c6@nixpkgs.nixlore.dev>
In-Reply-To: <598996@nixpkgs.nixlore.dev>
References: <598996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598996/commits/5fb7398329c61fb87ce8cebf2a9b7f1ae830f4ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper-gui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redumper-gui/package.nix b/pkgs/by-name/re/redumper-gui/package.nix
index 5720641bf102..416fa4bfd1e5 100644
--- a/pkgs/by-name/re/redumper-gui/package.nix
+++ b/pkgs/by-name/re/redumper-gui/package.nix
@@ -28,7 +28,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "redumper-gui";
-  version = "1.2.0";
+  version = "1.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Deterous";
     repo = "Redumper-GUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s9HPnfuUYcvyWrccq8Z1MZBw2FketnvTeOi0Ltukjfc=";
+    hash = "sha256-XG7JmHiLQ5nwYybDDFIdrd81jyZbzgkSJwsEh121xSc=";
   };
 
   postPatch = ''
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
-  cargoHash = "sha256-r8AvSP2BRTDJL7QbV1JiFdm9n4lcmqa6JC3rAtuhbOU=";
+  cargoHash = "sha256-6fDL9Odm2E011MTZeiUhDrdE/sAJv1Mdto/9rFbA1b0=";
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
