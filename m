From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typesetter: 0.16.5 -> 0.16.8
Date: Tue, 03 Nov 2026 19:19:46 +0000
Message-ID: <582798.patch.a0f93e167ce2@nixpkgs.nixlore.dev>
In-Reply-To: <582798@nixpkgs.nixlore.dev>
References: <582798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582798/commits/a0f93e167ce281a398a844275530873d844f3b13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesetter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index b14c6a5f6501..eaabba3b48cc 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -31,19 +31,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typesetter";
-  version = "0.16.5";
+  version = "0.16.8";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "haydn";
     repo = "typesetter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fEjA8BlVsjqj9Nng9nCfmPtN3B1E+SOS6wMxbyaTEIY=";
+    hash = "sha256-biovB5HQ7LdGco+5J5LK9jQPU5wE6U0qgOUB7HCEI3I=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-arLIL1ftluVpGNI4owAHMXmcNDHMb9IxZTmlrGESn3A=";
+    hash = "sha256-palaxwqWEaN+t2itGjK66CPihKQuGsmt3xoyA+tE1MI=";
   };
 
   # Upstream does not install desktop/MIME files on darwin, so the corresponding post-install hooks
