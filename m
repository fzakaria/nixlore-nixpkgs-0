From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: update repo owner
Date: Sun, 08 Feb 2026 13:55:40 +0000
Message-ID: <488340.patch.f32582e1d58e@nixpkgs.nixlore.dev>
In-Reply-To: <488340@nixpkgs.nixlore.dev>
References: <488340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488340/commits/f32582e1d58e3f54d06cab521ba07135612a671a
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index e5358ff18462..0013bfceb1de 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "25.11";
 
   src = fetchFromGitHub {
-    owner = "YaLTeR";
+    owner = "niri-wm";
     repo = "niri";
     tag = "v${finalAttrs.version}";
     hash = "sha256-FC9eYtSmplgxllCX4/3hJq5J3sXWKLSc7at8ZUxycVw=";
@@ -118,7 +118,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # Upstream recommends setting the commit hash manually when in a
     # build environment where the Git repository is unavailable.
-    # See https://github.com/YaLTeR/niri/wiki/Packaging-niri#version-string
+    # See https://github.com/niri-wm/niri/wiki/Packaging-niri#version-string
     NIRI_BUILD_COMMIT = "Nixpkgs";
   };
 
@@ -133,8 +133,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Scrollable-tiling Wayland compositor";
-    homepage = "https://github.com/YaLTeR/niri";
-    changelog = "https://github.com/YaLTeR/niri/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/niri-wm/niri";
+    changelog = "https://github.com/niri-wm/niri/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       sodiboo
