From: "Fabio Batista" <fabio@atelie.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: update download URLs to non-CDN links
Date: Wed, 07 Oct 2026 18:02:30 +0000
Message-ID: <571448.patch.1d27ee7ba186@nixpkgs.nixlore.dev>
In-Reply-To: <571448@nixpkgs.nixlore.dev>
References: <571448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571448/commits/1d27ee7ba186eeb840c9c0db3e2b6b82f987dd1c
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #571434
---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index a44d728927a4..2136f9873e0f 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -64,11 +64,11 @@ let
     in
     selectKernel {
       linux = fetchzip {
-        url = "https://download-cdn.jetbrains.com/toolbox/jetbrains-toolbox-${version}${archSuffix}.tar.gz";
+        url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}${archSuffix}.tar.gz";
         inherit hash;
       };
       darwin = fetchurl {
-        url = "https://download-cdn.jetbrains.com/toolbox/jetbrains-toolbox-${version}${archSuffix}.dmg";
+        url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}${archSuffix}.dmg";
         inherit hash;
       };
     };
