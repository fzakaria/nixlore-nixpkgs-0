From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.bstr: 0.0.2 -> 0.0.3
Date: Mon, 12 Jan 2026 19:54:47 +0000
Message-ID: <479460.patch.a32317c264fd@nixpkgs.nixlore.dev>
In-Reply-To: <479460@nixpkgs.nixlore.dev>
References: <479460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479460/commits/a32317c264fd16b82799a8a3d6eb0528468436fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bstr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bstr/default.nix b/pkgs/development/ocaml-modules/bstr/default.nix
index 37e342db4400..e2b255918a42 100644
--- a/pkgs/development/ocaml-modules/bstr/default.nix
+++ b/pkgs/development/ocaml-modules/bstr/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "bstr";
-  version = "0.0.2";
+  version = "0.0.3";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/bstr/releases/download/v${version}/bstr-${version}.tbz";
-    hash = "sha256-/zvzCBzT014OesTmxGBDB98ZRU++YNDLUZ8uaDK3keM=";
+    hash = "sha256-UDxPdPZ9FuMN2WKnU+07yhRpKCwiAjkvWw4bfiqbRWI=";
   };
 
   meta = {
