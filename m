From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] noise-repellent: 0.3.2 -> 0.4.1
Date: Sun, 25 Oct 2026 20:25:20 +0000
Message-ID: <578969.patch.c1dfb33e1c76@nixpkgs.nixlore.dev>
In-Reply-To: <578969@nixpkgs.nixlore.dev>
References: <578969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578969/commits/c1dfb33e1c7671247c0f52552dfedcc7307b70c8
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noise-repellent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noise-repellent/package.nix b/pkgs/by-name/no/noise-repellent/package.nix
index 16ed40932206..a374cf49440f 100644
--- a/pkgs/by-name/no/noise-repellent/package.nix
+++ b/pkgs/by-name/no/noise-repellent/package.nix
@@ -18,7 +18,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "noise-repellent";
-  version = "0.3.2";
+  version = "0.4.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lucianodato";
     repo = "noise-repellent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DDURrWUcFaJxOEg8+51caYnYPXZZJhSqTJd9HGvzZ3g=";
+    hash = "sha256-cv2eqY4x5Nj2nFVKTYwY1mYCkv5/icM2cGw4cN225ug=";
   };
 
   nativeBuildInputs = [
