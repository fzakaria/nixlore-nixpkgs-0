From: =?utf-8?b?zrt4Lng=?= <44802527+corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-classic: 8.3.0 -> 8.3.1
Date: Fri, 20 Nov 2026 17:12:22 +0000
Message-ID: <590924.patch.fed8c8bb3ec2@nixpkgs.nixlore.dev>
In-Reply-To: <590924@nixpkgs.nixlore.dev>
References: <590924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590924/commits/fed8c8bb3ec234ea042e39c01e0815925ff31e92
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vim-classic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vim-classic/package.nix b/pkgs/by-name/vi/vim-classic/package.nix
index 817698bbcaf9..94e3fefae64f 100644
--- a/pkgs/by-name/vi/vim-classic/package.nix
+++ b/pkgs/by-name/vi/vim-classic/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vim-classic";
-  version = "8.3.0";
+  version = "8.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~sircmpwn";
     repo = "vim-classic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BJuxs7pOMmPVew+W3d/6KFEah6I8TQoRJ4SK8/4daas=";
+    hash = "sha256-KXabZtkjYX8SfbDXsFZhSdAf9IcFy/5x2BFQqzSxiu8=";
   };
 
   buildInputs = [
