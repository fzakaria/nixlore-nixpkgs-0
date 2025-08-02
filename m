From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime: add missing libstdcxx
Date: Sat, 02 Aug 2025 20:21:34 +0000
Message-ID: <430463.patch.a2728e4b9df1@nixpkgs.nixlore.dev>
In-Reply-To: <430463@nixpkgs.nixlore.dev>
References: <430463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430463/commits/a2728e4b9df16743fe60b6bff5a85502f81d2512
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/su/sublime/package.nix b/pkgs/by-name/su/sublime/package.nix
index 11e3cd0b59c8..f6804d25dd4b 100644
--- a/pkgs/by-name/su/sublime/package.nix
+++ b/pkgs/by-name/su/sublime/package.nix
@@ -7,6 +7,7 @@
   cairo,
   gtk2,
   makeDesktopItem,
+  gccNGPackages_15,
 }:
 let
   libPath = lib.makeLibraryPath [
@@ -14,6 +15,7 @@ let
     xorg.libX11
     gtk2
     cairo
+    gccNGPackages_15.libstdcxx
   ];
 in
 
