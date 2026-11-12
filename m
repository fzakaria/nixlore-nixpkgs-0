From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcube: 1.7.5 -> 1.7.6
Date: Thu, 12 Nov 2026 23:58:15 +0000
Message-ID: <587431.patch.d9a18362fb4e@nixpkgs.nixlore.dev>
In-Reply-To: <587431@nixpkgs.nixlore.dev>
References: <587431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587431/commits/d9a18362fb4e440c33c76ffcf8e26767e463b8b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6f0788d7389e9d74470884913efa41989dc2a38)
---
 pkgs/servers/roundcube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
index cac799cae046..3768c8f01947 100644
--- a/pkgs/servers/roundcube/default.nix
+++ b/pkgs/servers/roundcube/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "roundcube";
-  version = "1.7.5";
+  version = "1.7.6";
 
   src = fetchurl {
     url = "https://github.com/roundcube/roundcubemail/releases/download/${version}/roundcubemail-${version}-complete.tar.gz";
-    sha256 = "sha256-k6ZslOPv/325MYfBydfzVUZkej4ee5MnzIeRFWTt+dE=";
+    sha256 = "sha256-AWgIW/C/7rXU7KO5cw7/vmENvbOApoVn0pL+xR8J2zY=";
   };
 
   patches = [ ./0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch ];
