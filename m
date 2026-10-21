From: "kawayww" <kawayww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tola: update meta attributes
Date: Wed, 21 Oct 2026 06:58:58 +0000
Message-ID: <576712.patch.cf2189709cc8@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712/commits/cf2189709cc897e67f6c238bb2cca923c4f54239
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tola/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index 0d1caca3abf2..7071180d09ab 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -34,9 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false;
 
   meta = {
-    description = "A static site generator for typst-based blog, written in Rust";
-    homepage = "https://github.com/tola-rs/tola-ssg";
+    description = "Typst-based static site generator";
+    homepage = "https://tola.build";
     license = lib.licenses.mit;
+    mainProgram = "tola";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       kawayww
       matthiasbeyer
