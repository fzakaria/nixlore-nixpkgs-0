From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsoap: 2.8.143 -> 2.8.144
Date: Mon, 27 Jul 2026 02:10:55 +0000
Message-ID: <546140.patch.4bf32c8b432f@nixpkgs.nixlore.dev>
In-Reply-To: <546140@nixpkgs.nixlore.dev>
References: <546140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546140/commits/4bf32c8b432fee099073be1fd129cfbe7c3c2331
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index 5dc54e63a8d3..47687472ad53 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsoap";
-  version = "2.8.143";
+  version = "2.8.144";
 
   src = fetchurl {
     url = "mirror://sourceforge/gsoap2/gsoap_${finalAttrs.version}.zip";
-    hash = "sha256-tTgVhMvIWRB4szmtoVn7BgWGwOHkZmtotKOVjvLisek=";
+    hash = "sha256-uYGBj7vUv59vT+rAMTaAD24Wp9C3UVkk/3omYcom5YE=";
   };
 
   buildInputs = [
