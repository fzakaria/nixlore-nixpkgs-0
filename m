From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynacat: 3.0.0 -> 3.0.1
Date: Tue, 06 Oct 2026 20:03:23 +0000
Message-ID: <571011.patch.0a843cac8b04@nixpkgs.nixlore.dev>
In-Reply-To: <571011@nixpkgs.nixlore.dev>
References: <571011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571011/commits/0a843cac8b04229c7fcac018867038dfa1eed71e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynacat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dy/dynacat/package.nix b/pkgs/by-name/dy/dynacat/package.nix
index b349e6455c42..cbeda0603921 100644
--- a/pkgs/by-name/dy/dynacat/package.nix
+++ b/pkgs/by-name/dy/dynacat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dynacat";
-  version = "3.0.0";
+  version = "3.0.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "Panonim";
     repo = "dynacat";
     tag = finalAttrs.version;
-    hash = "sha256-rsZTIEXxyLYYqyoy8NGUN6jOWTx1WPDyom56D1mevbI=";
+    hash = "sha256-RGR5C94PDv6XJek8zs1uQdhZNANnDN+csYGEZIDHhYU=";
   };
 
   vendorHash = "sha256-mpEeOPYhqJABNxheSHYWngyYJQJJTqtiW7dlm+O4LpI=";
