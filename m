From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.httpcats: 0.3.3 -> 0.3.4
Date: Mon, 09 Nov 2026 13:43:14 +0000
Message-ID: <585470.patch.741fbab4155f@nixpkgs.nixlore.dev>
In-Reply-To: <585470@nixpkgs.nixlore.dev>
References: <585470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585470/commits/741fbab4155fbdab8c817dc5af053a531306b6e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/httpcats/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/httpcats/default.nix b/pkgs/development/ocaml-modules/httpcats/default.nix
index ef7e3e2b5407..faa1f613d1fe 100644
--- a/pkgs/development/ocaml-modules/httpcats/default.nix
+++ b/pkgs/development/ocaml-modules/httpcats/default.nix
@@ -18,11 +18,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "httpcats";
-  version = "0.3.3";
+  version = "0.3.4";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/httpcats/releases/download/v${finalAttrs.version}/httpcats-${finalAttrs.version}.tbz";
-    hash = "sha256-4H7Mbtmunb9a4k9//MQ5NX034+/idIxNTg3K1zLqNxI=";
+    hash = "sha256-lYHXFn3E+c7ljuXaqptzRWFQSkhmgWnr71xu1bADE2Y=";
   };
 
   propagatedBuildInputs = [
