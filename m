From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuna: 1.980 -> 1.992
Date: Sat, 07 Nov 2026 05:34:11 +0000
Message-ID: <584285.patch.1bddc5317fd3@nixpkgs.nixlore.dev>
In-Reply-To: <584285@nixpkgs.nixlore.dev>
References: <584285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584285/commits/1bddc5317fd3bf5a6113e1fc486735eb57bbda47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuna/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix
index defbf7db4ffc..a74a5756bd21 100644
--- a/pkgs/by-name/ku/kuna/package.nix
+++ b/pkgs/by-name/ku/kuna/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kuna";
-  version = "1.980";
+  version = "1.992";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Noelo-Lab";
     repo = "kuna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tp0eYpNCVYIo4eHuPC068xAsOHKRRNMdWSjMUfA6u3s=";
+    hash = "sha256-hCtTtjuPVszRj5YePcCpBpWVbEPfuqI3sirIHW4IVBk=";
   };
 
-  cargoHash = "sha256-YgszQlq5uhmKqbgqpvbX/ox2Jtm3GB8QND61DB/Tohs=";
+  cargoHash = "sha256-sEveoznKZqEOEw5TMBxvDxk0dAos5sqeQ93xKhjlRnw=";
   cargoRoot = "decompiler";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
