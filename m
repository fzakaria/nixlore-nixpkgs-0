From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packages-config.nix: remove redundant package sets
Date: Mon, 25 Aug 2025 18:27:18 +0000
Message-ID: <436841.patch.52e38450f49c@nixpkgs.nixlore.dev>
In-Reply-To: <436841@nixpkgs.nixlore.dev>
References: <436841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436841/commits/52e38450f49c2739ef0a2c41f9b8ffc7f9d643cc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these package set where already recoursed into
---
 pkgs/top-level/packages-config.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index b90bbcb080a8..eb69a04b807b 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -11,19 +11,15 @@
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
       inherit (super)
-        agdaPackages
-        apacheHttpdPackages
         fusePackages
         gns3Packages
         haskellPackages
-        idrisPackages
         nodePackages
         nodePackages_latest
         platformioPackages
         rPackages
         roundcubePlugins
         sourceHanPackages
-        zabbix60
         windows
         ;
 
