From: "Divy Srivastava" <me@littledivy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: 2.5.6 -> 2.6.1
Date: Wed, 17 Dec 2025 17:51:53 +0000
Message-ID: <471731.patch.aeab85e13439@nixpkgs.nixlore.dev>
In-Reply-To: <471731@nixpkgs.nixlore.dev>
References: <471731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471731/commits/aeab85e13439d22802a1ef7f80fa051c5f3af016
X-GitHub-Login: littledivy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/denoland/deno/releases/tag/v2.6.1
---
 pkgs/by-name/de/deno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 58884dd9b516..5c8d78f79875 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -29,17 +29,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
-  version = "2.5.6";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "deno";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true; # required for tests
-    hash = "sha256-Ppw2fyfFvSmGO+FcEvclkOU7LATOqkYH3wErBdKgWJY=";
+    hash = "sha256-oH1OPTf/IVyIkpuDo9jXG32zr5HyJcQzihcJjZ4pL2k=";
   };
 
-  cargoHash = "sha256-EN87p8wX5QAzf3cWfX8I/+XzYRc9rA5EWj996iUpSPg=";
+  cargoHash = "sha256-q8IMjAXiaWm5lDsgnn3vn+O4iVBCAIelhFZTkM120i8=";
 
   patches = [
     # Patch out the remote upgrade (deno update) check.
