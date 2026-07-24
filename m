From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libosip: 5.3.1 -> 5.3.2
Date: Fri, 24 Jul 2026 12:36:20 +0000
Message-ID: <545226.patch.2365696627e6@nixpkgs.nixlore.dev>
In-Reply-To: <545226@nixpkgs.nixlore.dev>
References: <545226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545226/commits/2365696627e689ffc74d0e0ab926c914223baedb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libosip/package.nix b/pkgs/by-name/li/libosip/package.nix
index b0515180856f..1a3e05729ba5 100644
--- a/pkgs/by-name/li/libosip/package.nix
+++ b/pkgs/by-name/li/libosip/package.nix
@@ -4,10 +4,10 @@
   fetchurl,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.3.1";
+  version = "5.3.2";
   src = fetchurl {
     url = "mirror://gnu/osip/libosip2-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-/oL+hBYIJmrBWlwRGCFtoAxVTVAG4odaisN1Kx5q3Hk=";
+    sha256 = "sha256-Fhhvb1VAk2tiw6rKboQJ4a8lzSKrw4grOTviFfSdOwA=";
   };
   pname = "libosip2";
 
