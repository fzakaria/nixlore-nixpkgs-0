From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intune-portal: 1.2508.17-noble -> 1.2511.7-noble
Date: Thu, 27 Nov 2025 01:41:18 +0000
Message-ID: <465456.patch.4ec4b0bb928d@nixpkgs.nixlore.dev>
In-Reply-To: <465456@nixpkgs.nixlore.dev>
References: <465456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465456/commits/4ec4b0bb928d548d8986a722803cb22015a182c7
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intune-portal/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index 436d8648805b..e5de6fd62eea 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -17,7 +17,6 @@
   sqlite,
   zlib,
   systemd,
-  msalsdk-dbusclient,
   pam,
   p11-kit,
   dbus,
@@ -30,11 +29,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2508.17-noble";
+  version = "1.2511.7-noble";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-UTP+Z6xsjr48deizuwVDb8GrpeeAf5RZwloXsZ7Um3E=";
+    hash = "sha256-MHvAmkemx28ZNcVloFNxJ03YbxrgVPvB7OOMYR6Oyo8=";
   };
 
   nativeBuildInputs = [ dpkg ];
@@ -59,7 +58,6 @@ stdenv.mkDerivation rec {
           sqlite
           zlib
           systemd
-          msalsdk-dbusclient
           dbus
         ];
         pam = lib.makeLibraryPath [ pam ];
