From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldpd: 1.0.19 -> 1.0.20
Date: Sat, 13 Sep 2025 19:23:15 +0000
Message-ID: <442713.patch.c3f3bd46caf0@nixpkgs.nixlore.dev>
In-Reply-To: <442713@nixpkgs.nixlore.dev>
References: <442713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442713/commits/c3f3bd46caf0c504d1fc3718b6984d9238343a43
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lldpd/lldpd/releases/tag/1.0.20
---
 pkgs/by-name/ll/lldpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index 8089fd578c96..e85b8cce0c92 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lldpd";
-  version = "1.0.19";
+  version = "1.0.20";
 
   src = fetchurl {
     url = "https://media.luffy.cx/files/lldpd/${pname}-${version}.tar.gz";
-    hash = "sha256-+H3zFj1eUTjakB0FWzhACXhdHrUP2xeiNDkQ/PMKmX8=";
+    hash = "sha256-YbjLItSHnmj3glovuOHpKrtKukdzl3zwJYvDLtn1VFA=";
   };
 
   configureFlags = [
