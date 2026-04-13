From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberchef: 10.21.0 -> 10.23.0
Date: Mon, 13 Apr 2026 23:31:20 +0000
Message-ID: <509771.patch.5a9f46ac7744@nixpkgs.nixlore.dev>
In-Reply-To: <509771@nixpkgs.nixlore.dev>
References: <509771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509771/commits/5a9f46ac77449128a06e074db9d5ebdd49dfff8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gchq/CyberChef/compare/v10.21.0...v10.23.0

Changelog: https://github.com/gchq/CyberChef/blob/v10.23.0/CHANGELOG.md
---
 pkgs/by-name/cy/cyberchef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index 8a47c17b1849..5b113a258f39 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -21,7 +21,7 @@ let
       categories = [ "Development" ];
     }
   );
-  version = "10.21.0";
+  version = "10.23.0";
 in
 stdenv.mkDerivation {
   pname = "cyberchef";
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_v${version}.zip";
-    hash = "sha256-5w5Bl8LAmpx3dHAwfq4ALKKoS6zRBsh1X7p7ek4dy/s=";
+    hash = "sha256-O2nPVWhKbXkfPNLcfrP3iZmB4uG7F3pgMB/Nt52/h38=";
     stripRoot = false;
   };
 
