From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] gnutls: 3.8.13 -> 3.8.14
Date: Fri, 04 Dec 2026 11:44:59 +0000
Message-ID: <597473.patch.3ffa2967082a@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/3ffa2967082a49bf21b95805d41e0b9386c08be0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114459.4mfJUlZi1uHqVTQKBAfnOWtj7bXmX8Upc0e80oWuNcM@z>

changelog: https://github.com/gnutls/gnutls/blob/3.8.14/NEWS
diff: https://github.com/gnutls/gnutls/compare/3.8.13...3.8.14

Fixes: CVE-2026-127039, CVE-2026-127040, CVE-2026-127231
(cherry picked from commit 1daa6b6db203311f8ae923da8cb7a39884e2035d)
---
 pkgs/by-name/gn/gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index df21d5943035..826bb4348ffe 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -60,11 +60,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnutls";
-  version = "3.8.13";
+  version = "3.8.14";
 
   src = fetchurl {
     url = "mirror://gnupg/gnutls/v${lib.versions.majorMinor finalAttrs.version}/gnutls-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/+2Owb8JwkJtTxSq43feR1O1PlN9aF5gTpmosWypyX4=";
+    hash = "sha256-fi0lgHH125Ygqn/zQlkzHQBPe+r6PrGFYM+vYKz78Co=";
   };
 
   outputs = [
