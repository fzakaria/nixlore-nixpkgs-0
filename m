From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groff: 1.24.1 -> 1.24.2
Date: Tue, 29 Sep 2026 09:45:57 +0000
Message-ID: <568196.patch.2c88b1a65180@nixpkgs.nixlore.dev>
In-Reply-To: <568196@nixpkgs.nixlore.dev>
References: <568196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568196/commits/2c88b1a65180fec77da4bbcd3067a3cbf9a53aca
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index 0b4ebba4d63f..8ffbf24bdcf0 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -41,11 +41,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "groff";
-  version = "1.24.1";
+  version = "1.24.2";
 
   src = fetchurl {
     url = "mirror://gnu/groff/groff-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dOKBl5W2r/QxrqyYPWOpyJaO6roqLrp9+LpMe0Hnz9g=";
+    hash = "sha256-+cHv1b6743/G4QY9t0c86N8ePgvk/w9DzgT85X6cXdk=";
   };
 
   patches = [
