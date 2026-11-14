From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expresslrs-configurator: 1.8.4 -> 1.8.5
Date: Sat, 14 Nov 2026 20:38:34 +0000
Message-ID: <588337.patch.2d18a54413f2@nixpkgs.nixlore.dev>
In-Reply-To: <588337@nixpkgs.nixlore.dev>
References: <588337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588337/commits/2d18a54413f2060881431e73013a932446b5e7f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expresslrs-configurator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
index 78b4724fdcd8..2074b1c224fd 100644
--- a/pkgs/by-name/ex/expresslrs-configurator/package.nix
+++ b/pkgs/by-name/ex/expresslrs-configurator/package.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "expresslrs-configurator";
-  version = "1.8.4";
+  version = "1.8.5";
   installPath = "share/${pname}";
   resourcesPath = "${installPath}/resources";
 in
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   src = fetchzip {
     url = "https://github.com/ExpressLRS/ExpressLRS-Configurator/releases/download/v${version}/${pname}-${version}.zip";
     stripRoot = false;
-    hash = "sha256-aP706aSHVdZlk+9tcIKrtmalQxDbobh4UFLXD3ItrEI=";
+    hash = "sha256-Eqg0kUBoedG04npLkWPkQFRIp07bNSowOvanG+DT/8w=";
   };
 
   nativeBuildInputs = [
