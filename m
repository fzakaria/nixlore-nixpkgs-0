From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liborbispkg-pkgtool: 0.3-unstable-2024-10-12 -> 0.3-unstable-2025-11-13
Date: Thu, 07 May 2026 07:34:24 +0000
Message-ID: <517576.patch.f573ed51544d@nixpkgs.nixlore.dev>
In-Reply-To: <517576@nixpkgs.nixlore.dev>
References: <517576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517576/commits/f573ed51544d44788338b02b033881cf03204381
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborbispkg-pkgtool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
index c901746957bc..daf7db94e7d4 100644
--- a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
+++ b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
@@ -5,13 +5,13 @@
 }:
 buildDotnetModule {
   pname = "liborbispkg-pkgtool";
-  version = "0.3-unstable-2024-10-12";
+  version = "0.3-unstable-2025-11-13";
 
   src = fetchFromGitHub {
     owner = "OpenOrbis";
     repo = "LibOrbisPkg";
-    rev = "75616a28de0f49f05eeff872211e806fb6de3818";
-    hash = "sha256-ySlMzUfJ0IXi/NWbj53jqCRDNm9Xh4TuffyKhNh4wuM=";
+    rev = "c1caa3ba25097fe602c0d842a0357bf7037b0838";
+    hash = "sha256-bCnaWooLHmUK5Say4fQINUuzTAmXr8qULmkD8bVVUjU=";
   };
 
   projectFile = "PkgTool.Core/PkgTool.Core.csproj";
@@ -21,7 +21,7 @@ buildDotnetModule {
   '';
 
   meta = {
-    description = "Library, GUI, CLI for creating, inspecting, and modifying PS4 PKG, SFO, PFS, and related filetypes";
+    description = "CLI for creating, inspecting, and modifying PS4 PKG, SFO, PFS, and related filetypes";
     homepage = "https://github.com/OpenOrbis/LibOrbisPkg";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.ryand56 ];
