From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-yubikey: 0.5.1 -> 0.6.0
Date: Sat, 05 Dec 2026 13:19:07 +0000
Message-ID: <597922.patch.6330d7de74d1@nixpkgs.nixlore.dev>
In-Reply-To: <597922@nixpkgs.nixlore.dev>
References: <597922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597922/commits/6330d7de74d10b00f609b3a5e4d839dc23e13c74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e36afbb9a3d835b9062626745d8d2093dfe961f)
---
 pkgs/by-name/ag/age-plugin-yubikey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index 10df405f10bd..4af07a46813d 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "age-plugin-yubikey";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "str4d";
     repo = "age-plugin-yubikey";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RmRc71BhDv1zAyuQ85sK/EXH+Wz6dAA5LqLtgmVWQ4c=";
+    hash = "sha256-BLiwOLXYR8cXV0RwB/mgGeYubAi3vwvvkHpnZz2FayY=";
   };
 
-  cargoHash = "sha256-7NAQyDelk8m1bTNi6ZrkL1S2h+/OjXQODkjbHfykF4Y=";
+  cargoHash = "sha256-vtamtRysiB22GA40gaeScQiElH9+VZcSa97CjTodhHA=";
 
   nativeBuildInputs = [
     pkg-config
