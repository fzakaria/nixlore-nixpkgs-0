From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36
Date: Tue, 28 Oct 2025 18:01:30 +0000
Message-ID: <456509.patch.c18477d26ac7@nixpkgs.nixlore.dev>
In-Reply-To: <456509@nixpkgs.nixlore.dev>
References: <456509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456509/commits/c18477d26ac77765c7842cfbba310a06006d5a90
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.6.q-33 no longer seems available on https://ftp.debian.org/debian/pool/main/t/tcp-wrappers/
---
 pkgs/by-name/tc/tcp_wrappers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
index e9319aaa4974..2ae24c1ca114 100644
--- a/pkgs/by-name/tc/tcp_wrappers/package.nix
+++ b/pkgs/by-name/tc/tcp_wrappers/package.nix
@@ -7,7 +7,7 @@
 
 let
   vanillaVersion = "7.6.q";
-  patchLevel = "33";
+  patchLevel = "36";
 in
 stdenv.mkDerivation rec {
   pname = "tcp-wrappers";
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   debian = fetchurl {
     url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${version}.debian.tar.xz";
-    hash = "sha256-Lykjyu4hKDS/DqQ8JAFhKDffHrbJ9W1gjBKNpdaNRew=";
+    hash = "sha256-t5W+9XKwNR1ecH49fop3ses4Ga2bUIiV/x/JqCa2z6Q=";
   };
 
   prePatch = ''
