From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m17n_lib: 1.8.6 -> 1.8.7
Date: Tue, 13 Oct 2026 14:27:12 +0000
Message-ID: <573610.patch.8b149def4681@nixpkgs.nixlore.dev>
In-Reply-To: <573610@nixpkgs.nixlore.dev>
References: <573610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573610/commits/8b149def46817842e0e8555af6074a44be09681a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m17n_lib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m1/m17n_lib/package.nix b/pkgs/by-name/m1/m17n_lib/package.nix
index 964194228b34..1808f5f01a64 100644
--- a/pkgs/by-name/m1/m17n_lib/package.nix
+++ b/pkgs/by-name/m1/m17n_lib/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "m17n-lib";
-  version = "1.8.6";
+  version = "1.8.7";
 
   src = fetchurl {
     url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
-    hash = "sha256-cSn+O3rVAPiLivhgXvB7lsh6deyYamlf/8CkCfRKfIY=";
+    hash = "sha256-pyz3jkAZgCCqBSF7mDndJguU1PLcWaWo1guue4QQTKo=";
   };
 
   strictDeps = true;
