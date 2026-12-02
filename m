From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: 4437 -> 4501
Date: Wed, 02 Dec 2026 16:22:55 +0000
Message-ID: <596696.patch.526744cfcb8f@nixpkgs.nixlore.dev>
In-Reply-To: <596696@nixpkgs.nixlore.dev>
References: <596696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596696/commits/526744cfcb8f18e3ec6490106500e386e5b59e00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vita3k/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index fbf67fd2ee55..3e8a50c92d35 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -27,7 +27,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "vita3k";
-  version = "4437";
+  version = "4501";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,9 +35,9 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Vita3K";
     repo = "Vita3K";
-    rev = "b123d9ddc974a5e81fdfba92f0eed9c4428d11d4";
+    rev = "0d3373810bdc5a89c136d5eda77fa274d2553137";
     fetchSubmodules = true;
-    hash = "sha256-PK5WP6O+NnXRjPGt5vTwhFzqI8mRyIH5mg+ojxyWolo=";
+    hash = "sha256-xzm7rOOdAId66jwUjAV0LhX+8thTIsqA01yMx0WZH9Q=";
   };
 
   patches = [
