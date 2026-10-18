From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wordcraft: 0.6.1 -> 0.8.0
Date: Sun, 18 Oct 2026 09:47:18 +0000
Message-ID: <575546.patch.4e515c14f7de@nixpkgs.nixlore.dev>
In-Reply-To: <575546@nixpkgs.nixlore.dev>
References: <575546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575546/commits/4e515c14f7dea1171a7dcc4360290ca9572d6d83
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index 4cd3d03c8eaf..721f238d9d8e 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -37,7 +37,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wordcraft";
-  version = "0.6.1";
+  version = "0.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "wordcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-10djkguZ4kJBvZTH5Oni5D0XZrfe1gayy7WhsBlpd+0=";
+    hash = "sha256-5zT+XjveKuuqaSsJnKZjerai0TaBO6s7LhrWKrvNcSU=";
   };
 
-  cargoHash = "sha256-L9NqKB/K/giJ4PmyevB389BHG2jEATHjWnGa15BVyUM=";
+  cargoHash = "sha256-Dvjl82GeD/lxrRMCOQJm8pxbVctSeMiRhtmUWpDjziE=";
 
   cargoBuildFlags = [
     "--package=wordcraft"
