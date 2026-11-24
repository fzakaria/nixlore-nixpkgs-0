From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls-plus: 18.7.0 -> 19.0.0
Date: Tue, 24 Nov 2026 08:48:16 +0000
Message-ID: <592486.patch.639a10d71123@nixpkgs.nixlore.dev>
In-Reply-To: <592486@nixpkgs.nixlore.dev>
References: <592486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592486/commits/639a10d711232c3fe1ee1dfafff2b53116e23fbe
X-GitHub-Login: Svenum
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
