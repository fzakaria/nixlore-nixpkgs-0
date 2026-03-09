From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] walker: 2.14.2 -> 2.15.1
Date: Mon, 09 Mar 2026 03:51:48 +0000
Message-ID: <498112.patch.b27d184e4b43@nixpkgs.nixlore.dev>
In-Reply-To: <498112@nixpkgs.nixlore.dev>
References: <498112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498112/commits/b27d184e4b4343da9653ff6bb7ce3fdc480e490e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/abenz1267/walker/releases/tag/v2.15.0
---
 pkgs/by-name/wa/walker/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 70e52b8f14cd..8496173e0569 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "walker";
-  version = "2.14.2";
+  version = "2.15.1";
 
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "walker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-y1jBFFO0u+V21y3YldHZozrDwVJVrdC+o3c4M8/rasU=";
+    hash = "sha256-8ybD6u78Em3Vbm+yFNa4mCxSDjr047Twcwo4jEz+3Uo=";
   };
 
-  cargoHash = "sha256-7QQdHbkwjVcZCd2FaBxLL5BUSoWjTsH1GuDhzh7DuRY=";
+  cargoHash = "sha256-UrZw/FXBWIl2fQbGrTnT0ae7XEKdvuJXZuUeYFFgzrs=";
 
   nativeBuildInputs = [
     gobject-introspection
@@ -60,6 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Wayland-native application runner";
     homepage = "https://github.com/abenz1267/walker";
+    changelog = "https://github.com/abenz1267/walker/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
