From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-09-18 -> 0-unstable-2026-09-22
Date: Tue, 22 Sep 2026 10:25:27 +0000
Message-ID: <565807.patch.762f2639d93b@nixpkgs.nixlore.dev>
In-Reply-To: <565807@nixpkgs.nixlore.dev>
References: <565807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565807/commits/762f2639d93b6f87c4dfb2d81b0308dbe0dda6e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 513280266d40..86770408b56f 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -77,13 +77,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-09-18";
+  version = "0-unstable-2026-09-22";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "b90af890b56cbd51c452d929fe71abcb8adaa36f";
-    hash = "sha256-CfSC0zEn1VUZaoBHi4a91n/QLTdpapygVf9c/v44X9E=";
+    rev = "8bf3efda1f46bff35634e6b1c50fd53c1719563c";
+    hash = "sha256-oQMIwNjFTCINx2XjEiggXh/91/5KvaPGPFLgTDUE6eU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
