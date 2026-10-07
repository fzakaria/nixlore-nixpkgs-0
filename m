From: "Nia" <hakase@litdevs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shottr: 1.9.2 -> 1.9.3b
Date: Wed, 07 Oct 2026 12:37:58 +0000
Message-ID: <571302.patch.a99eec1472e2@nixpkgs.nixlore.dev>
In-Reply-To: <571302@nixpkgs.nixlore.dev>
References: <571302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571302/commits/a99eec1472e22aea79b59751c73228bf6b99cd3d
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shottr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
index 80ffb6c9a61d..30b6cff269b5 100644
--- a/pkgs/by-name/sh/shottr/package.nix
+++ b/pkgs/by-name/sh/shottr/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shottr";
-  version = "1.9.2";
+  version = "1.9.3b";
 
   src = fetchurl {
     url = "https://shottr.cc/dl/Shottr-${finalAttrs.version}.dmg";
-    hash = "sha256-iaZMZhXNOVUzYijpT/rx10zGne+IxwAW5X35tI2sI6U=";
+    hash = "sha256-nevrubkanf4sST3B9d3HiirSWtXrus/KYLeYXcFYIN4=";
   };
 
   nativeBuildInputs = [ undmg ];
