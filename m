From: "aliheidary1381" <31212739+aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build error for makemkv package.
Date: Thu, 26 Feb 2026 17:50:58 +0000
Message-ID: <494441.patch.b7ad69bbc97f@nixpkgs.nixlore.dev>
In-Reply-To: <494441@nixpkgs.nixlore.dev>
References: <494441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494441/commits/b7ad69bbc97f48a62df5c762b3f561201b25d6a8
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makemkv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index d41778ef3915..b27eddabc8bb 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -12,6 +12,7 @@
   rubyPackages,
   writeShellApplication,
   zlib,
+  expat,
 
   withJava ? true,
   jre_headless,
@@ -55,6 +56,7 @@ stdenv.mkDerivation (
       openssl
       qt5.qtbase
       zlib
+      expat
     ];
     runtimeDependencies = [ (lib.getLib curl) ];
 
