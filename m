From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clavy: 0.1.0 -> 0.1.1
Date: Fri, 10 Apr 2026 15:22:27 +0000
Message-ID: <508647.patch.9d90a264ae0a@nixpkgs.nixlore.dev>
In-Reply-To: <508647@nixpkgs.nixlore.dev>
References: <508647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508647/commits/9d90a264ae0a020e36fed61ef9ae2dec61939b63
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clavy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clavy/package.nix b/pkgs/by-name/cl/clavy/package.nix
index 5ed19614508a..6ce51f68946a 100644
--- a/pkgs/by-name/cl/clavy/package.nix
+++ b/pkgs/by-name/cl/clavy/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clavy";
-  version = "0.1.0";
+  version = "0.1.1";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rami3l";
     repo = "clavy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2GDZKvIHhsAUUXRIU6Ql6TF1tGY6wNNeekZRStbux3o=";
+    hash = "sha256-9EhxUa2z0aBnvFJ/h/5xD0sG7yxEpp5F0XG5Paoj0es=";
   };
 
-  cargoHash = "sha256-qfL4RIaznfiucYf7qhu3PH0acqNI32uZW77BlvqYHqY=";
+  cargoHash = "sha256-giqr84nuFh94jIQjqAxmxDiBQ68375+6TD9BQSWkYkU=";
 
   nativeBuildInputs = [
     git # Git2 support
