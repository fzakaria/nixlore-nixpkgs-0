From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] rapidjson: 1.1.0-unstable-2025-02-05 -> 1.1.0-unstable-2026-11-03
Date: Mon, 16 Nov 2026 08:24:43 +0000
Message-ID: <588926.patch.0a9e56fa55fa@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/0a9e56fa55fa43a5e53b6e86d5a2af295e49d8be
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidjson/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 4221adb22a64..e39ef0c225af 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidjson";
-  version = "1.1.0-unstable-2025-02-05";
+  version = "1.1.0-unstable-2026-11-03";
 
   outputs = [
     "out"
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Tencent";
     repo = "rapidjson";
-    rev = "24b5e7a8b27f42fa16b96fc70aade9106cf7102f";
-    hash = "sha256-oHHLYRDMb7Y/k0CwsdsxPC5lglr2IChQi0AiOMiFn78=";
+    rev = "297637bc0a0f00dc504dbc1a47ebdaa577f8ae19";
+    hash = "sha256-VW7nkgByMJseWWPsSklzdtUiX0tPVWfLj1Tr3x11TT4=";
   };
 
   patches = [
