From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intune-portal: 1.2503.10-noble -> 1.2511.7-noble
Date: Wed, 26 Nov 2025 23:58:27 +0000
Message-ID: <465429.patch.d63f9340c7f9@nixpkgs.nixlore.dev>
In-Reply-To: <465429@nixpkgs.nixlore.dev>
References: <465429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465429/commits/d63f9340c7f94bf2e4ea76220c36f6dbf91da42c
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intune-portal/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index c3bce48295b4..fddef9372ab7 100644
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
-  version = "1.2503.10-noble";
+  version = "1.2511.7-noble";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/24.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-NlJ8m7V1yLErOntprHs3EagPtwSzYWd7NBH0jc72+i4=";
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
