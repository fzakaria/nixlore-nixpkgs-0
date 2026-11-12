From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkmon: 0.3.1 -> 0.4.0
Date: Thu, 12 Nov 2026 19:34:10 +0000
Message-ID: <587329.patch.b92de7145a35@nixpkgs.nixlore.dev>
In-Reply-To: <587329@nixpkgs.nixlore.dev>
References: <587329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587329/commits/b92de7145a3529c12c3715f1bcca7133f7d44145
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkmon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rk/rkmon/package.nix b/pkgs/by-name/rk/rkmon/package.nix
index 99f3f4609b4a..998951a29bc4 100644
--- a/pkgs/by-name/rk/rkmon/package.nix
+++ b/pkgs/by-name/rk/rkmon/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "rkmon";
-  version = "0.3.1";
+  version = "0.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "isac322";
     repo = "rkmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LFvv/CvZxtulGQdFVU7XVDitzgQwkOIFF9mfZBAUe1Y=";
+    hash = "sha256-JDAJfXll8tNyGRQ4e9GmeW9QHWGPgxabH3hGq6kO0dM=";
   };
 
-  vendorHash = "sha256-f9+5iVGvkLuFHqDdeSvx4Vu6paVsRS0EZxKB9a3sr/I=";
+  vendorHash = "sha256-x3i0/v/3o2DXdrARDi0gAPxc4pOtYKwngn1IkBIJ9A4=";
 
   ldflags = [
     "-s"
