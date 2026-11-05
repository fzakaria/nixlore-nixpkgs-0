From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maddy: 0.9.6 -> 0.9.7
Date: Thu, 05 Nov 2026 14:09:04 +0000
Message-ID: <583627.patch.4879fff5dda9@nixpkgs.nixlore.dev>
In-Reply-To: <583627@nixpkgs.nixlore.dev>
References: <583627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583627/commits/4879fff5dda9ba19a50f4134ec57cd0a64dc9435
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maddy/package.nix b/pkgs/by-name/ma/maddy/package.nix
index 5373a73f77d6..93a261c98cb5 100644
--- a/pkgs/by-name/ma/maddy/package.nix
+++ b/pkgs/by-name/ma/maddy/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "maddy";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "foxcpp";
     repo = "maddy";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-p/rg/7IERBBel6dX7FnrtE76WYLtaYXmBmRMfAdJ1XU=";
+    sha256 = "sha256-2FjuyIqI/tLX79m+E+2ev0yZwF0JNF3hlGtANmS8Xg8=";
   };
 
-  vendorHash = "sha256-6/b82Cnva6pFJ8WfMYnYrr2BDa+3g7PXMvGRlqtoJ2o=";
+  vendorHash = "sha256-3f7FKtZpTTjvL6HRdSyivJe+QrMtzSkwJv81wNxRWqk=";
 
   tags = [ "libpam" ];
 
