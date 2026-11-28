From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubeb: 0-unstable-2026-10-22 -> 0-unstable-2026-11-25
Date: Sat, 28 Nov 2026 09:49:15 +0000
Message-ID: <594522.patch.6cfb98e39686@nixpkgs.nixlore.dev>
In-Reply-To: <594522@nixpkgs.nixlore.dev>
References: <594522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594522/commits/6cfb98e396869013f9d1dbfa7de170f92e99c9ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubeb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index 18e0964be060..f087586f10df 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
-  version = "0-unstable-2026-10-22";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cubeb";
-    rev = "dcd7cddafa4b95776cf5d117549ad58e17f23764";
-    hash = "sha256-1eFKin4K8pPeiTz0VfuGfCB8OQCmBFJ4oF47vRl9btE=";
+    rev = "b98ab8959f8906e0facb717dc7eb55c9244075d8";
+    hash = "sha256-JNpB9a2mRdDJWndyRrErcYCgm3B1FX96yYmaZDFoP94=";
   };
 
   outputs = [
