From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rom: 0.3.1 -> 0.4.0
Date: Sat, 07 Nov 2026 05:33:41 +0000
Message-ID: <584284.patch.040ed48a6e4b@nixpkgs.nixlore.dev>
In-Reply-To: <584284@nixpkgs.nixlore.dev>
References: <584284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584284/commits/040ed48a6e4b5dd7fba479cafee1a0c08a469416
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
index 8378fc6655e6..a3d3d04f8842 100644
--- a/pkgs/by-name/ro/rom/package.nix
+++ b/pkgs/by-name/ro/rom/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rom";
-  version = "0.3.1";
+  version = "0.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "manic-systems";
     repo = "rom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c/LlexaefKTbAoz85ehO6h21S/nI3piszZZMIsUNDDk=";
+    hash = "sha256-DDoke7/RqXX/1ccS3No2DnkXo8Im8eokrGZyCDayHlk=";
   };
 
-  cargoHash = "sha256-92cikSkMicuSv8eK7J6J8BEnjnxKNQmKtVCS5OPGyhM=";
+  cargoHash = "sha256-TQj4Mgcd948vPPsYrbOTgVpmyEHOxysa/a4a4m+WbIk=";
 
   passthru.updateScript = nix-update-script { };
 
