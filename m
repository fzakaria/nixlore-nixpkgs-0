From: "cprice11" <krister.price+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trelby: Update homepage
Date: Tue, 16 Sep 2025 01:04:36 +0000
Message-ID: <443308.patch.6c28813c41ae@nixpkgs.nixlore.dev>
In-Reply-To: <443308@nixpkgs.nixlore.dev>
References: <443308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443308/commits/6c28813c41ae6704634f8a84d040faae96014488
X-GitHub-Login: cprice11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current homepage url doesn't link to the homepage on search.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/tr/trelby/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trelby/package.nix b/pkgs/by-name/tr/trelby/package.nix
index 597f40fb7899..bce17334a878 100644
--- a/pkgs/by-name/tr/trelby/package.nix
+++ b/pkgs/by-name/tr/trelby/package.nix
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Free, multiplatform, feature-rich screenwriting program";
-    homepage = "www.trelby.org";
+    homepage = "https://www.trelby.org";
     downloadPage = "https://github.com/trelby/trelby";
     mainProgram = "trelby";
     license = lib.licenses.gpl2Only;
