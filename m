From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjournal: 0.8.6 -> 0.8.7
Date: Fri, 13 Nov 2026 18:21:18 +0000
Message-ID: <587793.patch.4b2ad462bd46@nixpkgs.nixlore.dev>
In-Reply-To: <587793@nixpkgs.nixlore.dev>
References: <587793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587793/commits/4b2ad462bd46c84f59527d21b7fe31b70008d0aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjournal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyjournal/package.nix b/pkgs/by-name/la/lazyjournal/package.nix
index 938ad58bb24e..811212433217 100644
--- a/pkgs/by-name/la/lazyjournal/package.nix
+++ b/pkgs/by-name/la/lazyjournal/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "0.8.6";
+  version = "0.8.7";
 in
 buildGoModule {
   pname = "lazyjournal";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "Lifailon";
     repo = "lazyjournal";
     tag = version;
-    hash = "sha256-PNA0vaesOomXSzqis8tn+Thseh60iy6QdejPlJqNQzc=";
+    hash = "sha256-+0EBWikgyC8cWMpJplqtXmKy+UzLqJnydnr7SjNYR04=";
   };
 
-  vendorHash = "sha256-lgCzGXOmj3KWKdktqcR+IkRFsDDdHCPhOtstpci8G/8=";
+  vendorHash = "sha256-aZc8UVxOcQnHJbCooAVv5x97joTWrddBFX7zY4x+ilo=";
 
   ldflags = [
     "-s"
