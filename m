From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.ajt-card-management: 26.2.21.0 -> 26.10.31.0
Date: Sat, 07 Nov 2026 08:49:16 +0000
Message-ID: <584334.patch.4867e1966530@nixpkgs.nixlore.dev>
In-Reply-To: <584334@nixpkgs.nixlore.dev>
References: <584334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584334/commits/4867e1966530c83d3237ff2b3608d5abfe3d85b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/ajt-card-management/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
index 8f6030b05695..9678bf117db2 100644
--- a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
+++ b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
@@ -6,12 +6,12 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "ajt-card-management";
-  version = "26.2.21.0";
+  version = "26.10.31.0";
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "learn-now-button";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9PLEEE9M+4LQX5xI7R/xORvykq9qf0k+Eo2UG71e1iM=";
+    hash = "sha256-MIGlymYle3GEMYMnBhdSHDu50RgI1meJBaIN/rIhmZw=";
     fetchSubmodules = true;
   };
   sourceRoot = "${finalAttrs.src.name}/card_management";
