From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspell: 0.60.8.2 -> 0.60.8.3
Date: Mon, 09 Nov 2026 02:25:54 +0000
Message-ID: <585228.patch.36f4aca2391d@nixpkgs.nixlore.dev>
In-Reply-To: <585228@nixpkgs.nixlore.dev>
References: <585228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585228/commits/36f4aca2391d87798aa18a38006c63541f3d3a3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: http://aspell.net/man-html/ChangeLog.html
(cherry picked from commit f27db16ad4ab63f11858f2e5a2f6a93c7d8e819a)
---
 pkgs/development/libraries/aspell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
index ab9173bcdbec..4acb1a3bb3b4 100644
--- a/pkgs/development/libraries/aspell/default.nix
+++ b/pkgs/development/libraries/aspell/default.nix
@@ -28,11 +28,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "aspell";
-  version = "0.60.8.2";
+  version = "0.60.8.3";
 
   src = fetchurl {
     url = "mirror://gnu/aspell/aspell-${version}.tar.gz";
-    hash = "sha256-V/5IY+rmBI9yJFqFdbRLcY+4XKFLn4wK/EGyVN/XaRk=";
+    hash = "sha256-BTTq4REyQFEg0R5Gv1lb1d0Ym8Ekunel3WquhhtIoWI=";
   };
 
   patches = lib.optional searchNixProfiles ./data-dirs-from-nix-profiles.patch;
