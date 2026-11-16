From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.5 -> 1.0.6 https://github.com/rustfs/rustfs/releases/tag/1.0.6
Date: Mon, 16 Nov 2026 03:35:52 +0000
Message-ID: <588873.patch.612b7a70474c@nixpkgs.nixlore.dev>
In-Reply-To: <588873@nixpkgs.nixlore.dev>
References: <588873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588873/commits/612b7a70474c059a0f2f695c48f028fda60366ad
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 0097b1e00de5..65b2c750df95 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -58,14 +58,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.5";
+  version = "1.0.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-Id6rkdyFtiMj+0v7HJaT7ZXgzOhIOy0qnymXg6ZOyjo=";
+    hash = "sha256-QggJsZgmjXs8n10rbS1UgepUJjNdJnGZx8SaeVTqtuE=";
   };
 
   postPatch = ''
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-+K4mCUlor2vEYUupKI39gVNN5RI1zyOY+EeiESeYNqE=";
+  cargoHash = "sha256-KFnkCQojiqVIv8K7EoSVWu8mpmDjLtl1ZJHbTVHkk98=";
 
   nativeBuildInputs = [
     pkg-config
