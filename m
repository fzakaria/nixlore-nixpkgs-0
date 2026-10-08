From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.desktop_notifications: 0.115.0 -> 0.116.0
Date: Thu, 08 Oct 2026 14:53:39 +0000
Message-ID: <571758.patch.e0027ec7bba2@nixpkgs.nixlore.dev>
In-Reply-To: <571758@nixpkgs.nixlore.dev>
References: <571758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571758/commits/e0027ec7bba27b10092f16bcaac07cada433d21e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell/plugins/desktop_notifications/package.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix b/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
index fb355f91d78b..1ca7b096a407 100644
--- a/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_desktop_notifications";
-  version = "0.115.0";
+  version = "0.116.0";
 
   src = fetchFromGitHub {
     owner = "FMotalleb";
     repo = "nu_plugin_desktop_notifications";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6J6CNc5NDBk5PgIbjUHjgzUXZuLX3Ws/FKtXjyxoqHo=";
+    hash = "sha256-8w1TXRiYUA9bRMcoJxPrSn91Y7LZI8a0g+C5gxUoRDc=";
   };
 
-  cargoHash = "sha256-yQqUm3pQn4U+9U37c/XajZIvosbbraMJTujhdFi6xRI=";
+  cargoHash = "sha256-UI9Qf6juyP/zQfJXNv1DLbSTljKPMcoDk22Kt3OtKRc=";
 
   passthru.updateScript = nix-update-script { };
 
