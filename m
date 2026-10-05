From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifpal: 1.6.1 -> 1.6.9
Date: Mon, 05 Oct 2026 11:43:05 +0000
Message-ID: <570481.patch.41e49a1d4dd5@nixpkgs.nixlore.dev>
In-Reply-To: <570481@nixpkgs.nixlore.dev>
References: <570481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570481/commits/41e49a1d4dd5dc08d28d4607ff70c418f1e2c195
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifpal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verifpal/package.nix b/pkgs/by-name/ve/verifpal/package.nix
index acf89203a192..af95090e5799 100644
--- a/pkgs/by-name/ve/verifpal/package.nix
+++ b/pkgs/by-name/ve/verifpal/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "verifpal";
-  version = "1.6.1";
+  version = "1.6.9";
 
   src = fetchFromGitHub {
     owner = "symbolicsoft";
     repo = "verifpal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7OeGuZV8M/0/Hjn3gD+iEqsPmSNAgUK/Usf4eEXoNJ4=";
+    hash = "sha256-RR+glYOQIciT5gii7H+7XV6dBzfJgCL9XzKhVcDh9Is=";
   };
 
-  cargoHash = "sha256-7uMs6DSZVUFZh1UBzAtyqJhQjuUVen0O9Mx8vmbMedY=";
+  cargoHash = "sha256-Y0z7mkkGtHhQkjG9skcsT7AwY75z6FbB9Hg45vDdWS0=";
 
   meta = {
     homepage = "https://verifpal.com/";
