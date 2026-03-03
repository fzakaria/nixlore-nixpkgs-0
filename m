From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entr: 5.7 -> 5.8
Date: Tue, 03 Mar 2026 12:39:06 +0000
Message-ID: <496202.patch.d424b68b467b@nixpkgs.nixlore.dev>
In-Reply-To: <496202@nixpkgs.nixlore.dev>
References: <496202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496202/commits/d424b68b467bdc75b9339022b6081950edb96174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/entr/package.nix b/pkgs/by-name/en/entr/package.nix
index daef393b4ffb..00b50dae92af 100644
--- a/pkgs/by-name/en/entr/package.nix
+++ b/pkgs/by-name/en/entr/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "entr";
-  version = "5.7";
+  version = "5.8";
 
   src = fetchurl {
     url = "https://eradman.com/entrproject/code/entr-${finalAttrs.version}.tar.gz";
-    hash = "sha256-kMXZQ4IMcM7zfrQaOCpupPXdf9le/vE7K1Ug0yD10Gc=";
+    hash = "sha256-3Jor3FVrK+kAwdjN9DLeJkkt5a8/+t4ADUv9l/MSK/s=";
   };
 
   postPatch = ''
