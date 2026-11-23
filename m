From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: 3.8.13 -> 3.8.14
Date: Mon, 23 Nov 2026 13:00:25 +0000
Message-ID: <592114.patch.b6f18d3aed2c@nixpkgs.nixlore.dev>
In-Reply-To: <592114@nixpkgs.nixlore.dev>
References: <592114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592114/commits/b6f18d3aed2c88c6e18ada210385ac73fdb50cda
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/gnutls/gnutls/blob/3.8.14/NEWS
diff: https://github.com/gnutls/gnutls/compare/3.8.13...3.8.14

Fixes: CVE-2026-127039, CVE-2026-127040, CVE-2026-127231
(cherry picked from commit 1daa6b6db203311f8ae923da8cb7a39884e2035d)
---
 pkgs/by-name/gn/gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 448bd4b1b110..054b13d10335 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -62,11 +62,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "gnutls";
-  version = "3.8.13";
+  version = "3.8.14";
 
   src = fetchurl {
     url = "mirror://gnupg/gnutls/v${lib.versions.majorMinor version}/gnutls-${version}.tar.xz";
-    hash = "sha256-/+2Owb8JwkJtTxSq43feR1O1PlN9aF5gTpmosWypyX4=";
+    hash = "sha256-fi0lgHH125Ygqn/zQlkzHQBPe+r6PrGFYM+vYKz78Co=";
   };
 
   outputs = [
