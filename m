From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] cubeb: 0-unstable-2026-11-25 -> 0-unstable-2026-12-03
Date: Thu, 10 Dec 2026 17:37:03 +0000
Message-ID: <600436.patch.072bc376eb13@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/072bc376eb13a451de7e65c038ac56ff5eef0ad4
X-GitHub-Login: bfortz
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
