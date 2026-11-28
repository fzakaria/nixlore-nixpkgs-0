From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingfisher: 2.19.0 -> 2.20.0
Date: Sat, 28 Nov 2026 11:29:01 +0000
Message-ID: <594542.patch.29ade6a078d8@nixpkgs.nixlore.dev>
In-Reply-To: <594542@nixpkgs.nixlore.dev>
References: <594542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594542/commits/29ade6a078d87d817ef34d70a909afad136386da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingfisher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index 178113ca24e6..2011619386b8 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kingfisher";
-  version = "2.19.0";
+  version = "2.20.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mongodb";
     repo = "kingfisher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QyzE6fj/OwdQ0MUYKGM8hvF4VZK3NIt8kv9V2q5Vlcs=";
+    hash = "sha256-sBca2OB/1hRKjvUxhvuTX1efH4H4r7NMZAli3H/tNrE=";
   };
 
-  cargoHash = "sha256-r4wtCOz2CMpuDeXk64zJjjex3MzjJfDL2XjAUzruFHQ=";
+  cargoHash = "sha256-A3hyLCvc4d2Gi3E3kWnpqJXQTsSQSxAaei81RLMJo0g=";
 
   nativeBuildInputs = [
     cmake
