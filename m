From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: 2.4.2 -> 2.4.3
Date: Sun, 11 Oct 2026 20:20:09 +0000
Message-ID: <572944.patch.f9465c93cbba@nixpkgs.nixlore.dev>
In-Reply-To: <572944@nixpkgs.nixlore.dev>
References: <572944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572944/commits/f9465c93cbba66c1544a9f49cac10d3e4bb71bd4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: http://www.mutt.org/
---
 pkgs/by-name/mu/mutt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index ba0beec34dd5..baa084601259 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -31,7 +31,7 @@ assert gpgmeSupport -> sslSupport;
 
 stdenv.mkDerivation rec {
   pname = "mutt";
-  version = "2.4.2";
+  version = "2.4.3";
   outputs = [
     "out"
     "doc"
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://ftp.mutt.org/pub/mutt/${pname}-${version}.tar.gz";
-    hash = "sha256-JwP/GlGpnDFj1P2ZisIumCu9VJPVEqfFvecWqK26A5Q=";
+    hash = "sha256-zpFU46/t5iLZi5CiLIfQbzIFHJMKmvsrfvQWVsTbyUg=";
   };
 
   patches = [
