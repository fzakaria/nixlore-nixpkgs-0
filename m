From: "Sebastian Blunt" <nix@sebastianblunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberchef: 10.19.4 -> 10.21.0
Date: Sun, 08 Feb 2026 19:21:49 +0000
Message-ID: <488424.patch.0c4165b99fb3@nixpkgs.nixlore.dev>
In-Reply-To: <488424@nixpkgs.nixlore.dev>
References: <488424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488424/commits/0c4165b99fb3e22aa5fe2902b94411f57499b686
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberchef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index bed595354e9e..8a47c17b1849 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -21,7 +21,7 @@ let
       categories = [ "Development" ];
     }
   );
-  version = "10.19.4";
+  version = "10.21.0";
 in
 stdenv.mkDerivation {
   pname = "cyberchef";
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_v${version}.zip";
-    hash = "sha256-eOMo7kdxC5HfmMrKUhGZU3vnBXibO2Fz1ftIS9RAbjY=";
+    hash = "sha256-5w5Bl8LAmpx3dHAwfq4ALKKoS6zRBsh1X7p7ek4dy/s=";
     stripRoot = false;
   };
 
