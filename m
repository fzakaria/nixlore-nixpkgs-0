From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tack: update description
Date: Fri, 27 Nov 2026 05:33:25 +0000
Message-ID: <593975.patch.814e0f794189@nixpkgs.nixlore.dev>
In-Reply-To: <593975@nixpkgs.nixlore.dev>
References: <593975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593975/commits/814e0f79418919130c8b7b5f6c2f7f2c68c99ef5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 17f8423ca9fe..d8b14f469cd5 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/manic-systems/tack";
-    description = "flake-like toml nix pins, lazily fetched and transformed";
+    description = "Full-featured pinning system for nix inputs";
     mainProgram = "tack";
     license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [
