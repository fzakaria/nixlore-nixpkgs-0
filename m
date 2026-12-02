From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.17.2 -> 0.17.3
Date: Wed, 02 Dec 2026 11:48:52 +0000
Message-ID: <596569.patch.5c960a8805e8@nixpkgs.nixlore.dev>
In-Reply-To: <596569@nixpkgs.nixlore.dev>
References: <596569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596569/commits/5c960a8805e83d80cbc73aaab85e1394486f0b82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index ef063a83828b..e9f41ef81648 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -40,7 +40,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotifast";
-  version = "0.17.2";
+  version = "0.17.3";
 
   __structuredAttrs = true;
 
@@ -48,10 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ccMYbLHgoHYzb+ikQgfegheLNTB6t6Bx7o9VAoqlPCg=";
+    hash = "sha256-vWzI8anVhhBqjB9/djYZ4B3u2aB9XIqgNPz3TIYvzVI=";
   };
 
-  cargoHash = "sha256-2mPuPkJn+46rhbJzjnCK14otZne9BwgNxP1e5b8Z65k=";
+  cargoHash = "sha256-gOJarFseeOUxhwEE+Y2wqwhjX0BVmDrF5/R8epPJ6uQ=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
