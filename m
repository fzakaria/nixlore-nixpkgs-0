From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angelscript: 2.37.0 -> 2.38.0
Date: Sun, 24 Aug 2025 15:26:17 +0000
Message-ID: <436505.patch.98a41b366978@nixpkgs.nixlore.dev>
In-Reply-To: <436505@nixpkgs.nixlore.dev>
References: <436505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436505/commits/98a41b36697896a9d67dc9e72d01aba8b0747877
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angelscript/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angelscript/package.nix b/pkgs/by-name/an/angelscript/package.nix
index 82ae8c96687d..a84cc9910126 100644
--- a/pkgs/by-name/an/angelscript/package.nix
+++ b/pkgs/by-name/an/angelscript/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "angelscript";
-  version = "2.37.0";
+  version = "2.38.0";
 
   src = fetchurl {
     url = "https://www.angelcode.com/angelscript/sdk/files/angelscript_${version}.zip";
-    sha256 = "sha256-DFLRaIAWoLJITpylSUccTild8GB3DFeEAUTGSBX1TxA=";
+    sha256 = "sha256-sztdvNoQMX72fWKDU9gyRphM5vysEC1Nwq7RIeulLm8=";
   };
 
   nativeBuildInputs = [
