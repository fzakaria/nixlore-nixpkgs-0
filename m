From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls-plus: 18.7.0 -> 19.0.0
Date: Mon, 23 Nov 2026 23:50:04 +0000
Message-ID: <592330.patch.bca44f720134@nixpkgs.nixlore.dev>
In-Reply-To: <592330@nixpkgs.nixlore.dev>
References: <592330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592330/commits/bca44f72013438a35d23f6c793834e39d46aca58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltex-ls-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
index 49f095779428..6272240d356c 100644
--- a/pkgs/by-name/lt/ltex-ls-plus/package.nix
+++ b/pkgs/by-name/lt/ltex-ls-plus/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "ltex-ls-plus";
-  version = "18.7.0";
+  version = "19.0.0";
 
   src = fetchurl {
     url = "https://github.com/ltex-plus/ltex-ls-plus/releases/download/${version}/ltex-ls-plus-${version}.tar.gz";
-    sha256 = "sha256-z15a7ilSVw43QMB4YO8qQ8mS6GkxQkaZhdMrIYh6xlg=";
+    sha256 = "sha256-AnVafsUqEoffYFp8u0eaVWHvlqiQIOUbWh5sskFx1t4=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
