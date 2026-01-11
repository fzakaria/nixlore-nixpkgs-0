From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbdb: 0.56 -> 0.57
Date: Sun, 11 Jan 2026 00:35:10 +0000
Message-ID: <478880.patch.c7242f64c334@nixpkgs.nixlore.dev>
In-Reply-To: <478880@nixpkgs.nixlore.dev>
References: <478880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478880/commits/c7242f64c3345bb7a793a254cf74208a2ef40b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lb/lbdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lb/lbdb/package.nix b/pkgs/by-name/lb/lbdb/package.nix
index 4afb5520bfee..b04a223950e5 100644
--- a/pkgs/by-name/lb/lbdb/package.nix
+++ b/pkgs/by-name/lb/lbdb/package.nix
@@ -28,11 +28,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "lbdb";
-  version = "0.56";
+  version = "0.57";
 
   src = fetchurl {
     url = "https://www.spinnaker.de/lbdb/download/lbdb-${version}.tar.gz";
-    sha256 = "sha256-uqaiO2E5TXkreyIeGWHZulcQYUyTJOj1mzXBJsK0504=";
+    sha256 = "sha256-IS/i5A317T5Ulrxegh5LBoOmyVI7iIXn6HtjS8+SOog=";
   };
 
   buildInputs = [
