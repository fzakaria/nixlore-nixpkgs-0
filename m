From: "bernborgess" <bernborgess@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 11.19.1 -> 12.0.0
Date: Mon, 02 Feb 2026 11:59:58 +0000
Message-ID: <486251.patch.edda76c79bba@nixpkgs.nixlore.dev>
In-Reply-To: <486251@nixpkgs.nixlore.dev>
References: <486251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486251/commits/edda76c79bbacdfb2e291b7230aaf2ddd0d0cfe2
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index 0c73ad9a4543..3882140ae58f 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flyway";
-  version = "11.19.1";
+  version = "12.0.0";
   src = fetchurl {
     url = "https://github.com/flyway/flyway/releases/download/flyway-${finalAttrs.version}/flyway-commandline-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-nI3eiVcCcMT9FF8gUCTzmOwjltUCGFwduEgreHCYpL4=";
+    sha256 = "sha256-aBAbpNL+wJ+XOS7g8Af94iCylJTE7DmlbViVxA/yV1M=";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
