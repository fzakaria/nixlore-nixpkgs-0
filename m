From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tsm-client: 8.2.1.0 -> 8.2.2.0
Date: Sat, 01 Aug 2026 19:09:19 +0000
Message-ID: <548168.patch.027a9b289dd8@nixpkgs.nixlore.dev>
In-Reply-To: <548168@nixpkgs.nixlore.dev>
References: <548168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548168/commits/027a9b289dd8ec02a57a1753d6201f698ab40bdb
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes ("What's new"):
https://www.ibm.com/docs/en/storage-protect/8.2.2?topic=whats-new#r_wn_tsmserver__title__3
---
 nixos/modules/programs/tsm-client.nix  | 2 +-
 pkgs/by-name/ts/tsm-client/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
index 142fd9256045..71f6edd62d0a 100644
--- a/nixos/modules/programs/tsm-client.nix
+++ b/nixos/modules/programs/tsm-client.nix
@@ -71,7 +71,7 @@ let
     {
       freeformType = attrsOf (either scalarType (listOf scalarType));
       # Client system-options file directives are explained here:
-      # https://www.ibm.com/docs/en/storage-protect/8.2.1?topic=utilities-processing-options
+      # https://www.ibm.com/docs/en/storage-protect/8.2.2?topic=utilities-processing-options
       options.servername = mkOption {
         type = servernameType;
         default = name;
diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index 75700f299c03..7ec3ee030f94 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -46,7 +46,7 @@
 # point to this derivations `/dsmi_dir` directory symlink.
 # Other environment variables might be necessary,
 # depending on local configuration or usage; see:
-# https://www.ibm.com/docs/en/storage-protect/8.2.1?topic=solaris-set-api-environment-variables
+# https://www.ibm.com/docs/en/storage-protect/8.2.2?topic=solaris-set-api-environment-variables
 
 let
 
@@ -93,10 +93,10 @@ let
 
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "tsm-client-unwrapped";
-    version = "8.2.1.0";
+    version = "8.2.2.0";
     src = fetchurl {
       url = mkSrcUrl finalAttrs.version;
-      hash = "sha512-Hlm4sk78I/+hVKwGsSDpwIihMqMeAlLtu4H/DLo2NVNMQnixZTYRch69hAR1PNaSS7qz8/oiI51AYTc6+JYdtA==";
+      hash = "sha512-cK0IL3D5IDJmN9SKIHDXB5wcO6vPtn7XwHVq3dEgg3feZS8FhE62wZopLQoGLYKg11kz34JVOqBtfouthZWbUA==";
     };
     inherit meta passthru;
 
