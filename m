From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubeb: 0-unstable-2026-11-25 -> 0-unstable-2026-12-03
Date: Tue, 08 Dec 2026 05:30:53 +0000
Message-ID: <599071.patch.59c97a6f9f0a@nixpkgs.nixlore.dev>
In-Reply-To: <599071@nixpkgs.nixlore.dev>
References: <599071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599071/commits/59c97a6f9f0ad39b9f6cb97c97ac8be3449a2c35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubeb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index f087586f10df..243821947e3d 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cubeb";
-    rev = "b98ab8959f8906e0facb717dc7eb55c9244075d8";
-    hash = "sha256-JNpB9a2mRdDJWndyRrErcYCgm3B1FX96yYmaZDFoP94=";
+    rev = "0f20bf772686988f1504888b63e4ce8e9ce8c970";
+    hash = "sha256-Jx+Xx4jlFCLVllUtaAWNuCITae5uFYhA6vhdF6rPH3w=";
   };
 
   outputs = [
