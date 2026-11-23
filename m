From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcube: 1.7.6 -> 1.7.7
Date: Mon, 23 Nov 2026 13:20:13 +0000
Message-ID: <592121.patch.bd6a551aa9e3@nixpkgs.nixlore.dev>
In-Reply-To: <592121@nixpkgs.nixlore.dev>
References: <592121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592121/commits/bd6a551aa9e32a3e10663d68fc7510667b251f63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roundcube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roundcube/package.nix b/pkgs/by-name/ro/roundcube/package.nix
index 3768c8f01947..145edb03ec3c 100644
--- a/pkgs/by-name/ro/roundcube/package.nix
+++ b/pkgs/by-name/ro/roundcube/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "roundcube";
-  version = "1.7.6";
+  version = "1.7.7";
 
   src = fetchurl {
     url = "https://github.com/roundcube/roundcubemail/releases/download/${version}/roundcubemail-${version}-complete.tar.gz";
-    sha256 = "sha256-AWgIW/C/7rXU7KO5cw7/vmENvbOApoVn0pL+xR8J2zY=";
+    sha256 = "sha256-zJNYonzaez5ixLZ1iJe8DxMv5YQg0CsuhCvn4Qod0/s=";
   };
 
   patches = [ ./0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch ];
