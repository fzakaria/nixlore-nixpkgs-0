From: =?utf-8?q?Markus_S=C3=BCtter?= <markus.suetter@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeradius: 3.2.7 -> 3.2.8
Date: Wed, 08 Oct 2025 15:17:41 +0000
Message-ID: <449965.patch.715103d0cf05@nixpkgs.nixlore.dev>
In-Reply-To: <449965@nixpkgs.nixlore.dev>
References: <449965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449965/commits/715103d0cf054cbf990c07fc8cc9c30b773001a6
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeradius/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeradius/package.nix b/pkgs/by-name/fr/freeradius/package.nix
index bb8e8f792c81..82c5975bef07 100644
--- a/pkgs/by-name/fr/freeradius/package.nix
+++ b/pkgs/by-name/fr/freeradius/package.nix
@@ -38,13 +38,13 @@ assert withRest -> withJson;
 
 stdenv.mkDerivation rec {
   pname = "freeradius";
-  version = "3.2.7";
+  version = "3.2.8";
 
   src = fetchFromGitHub {
     owner = "FreeRADIUS";
     repo = "freeradius-server";
     tag = "release_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-FG0/quBB5Q/bdYQqkFaZc/BhcIC/n2uVstlIGe4EPvE=";
+    hash = "sha256-NvcXTT0jp3WR/w+JWcNESg6iNYqIV8QAlM8MxpYkpjs=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
