From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.curl: 0.10.0 -> 0.10.1
Date: Sun, 25 Oct 2026 13:45:50 +0000
Message-ID: <578805.patch.24a623797bb2@nixpkgs.nixlore.dev>
In-Reply-To: <578805@nixpkgs.nixlore.dev>
References: <578805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578805/commits/24a623797bb263b405b973d1d5e2a7070c9b8da2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/curl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/curl/default.nix b/pkgs/development/ocaml-modules/curl/default.nix
index 0be382e4f9a6..b61b6b72e936 100644
--- a/pkgs/development/ocaml-modules/curl/default.nix
+++ b/pkgs/development/ocaml-modules/curl/default.nix
@@ -9,11 +9,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "curl";
-  version = "0.10.0";
+  version = "0.10.1";
   minimalOCamlVersion = "4.11";
   src = fetchurl {
     url = "https://github.com/ygrek/ocurl/releases/download/${finalAttrs.version}/curl-${finalAttrs.version}.tbz";
-    hash = "sha256-wU4hX9p/lCkqdY2a6Q97y8IVZMkZGQBkAR/M3PehKRQ=";
+    hash = "sha256-ZJmBtnR0tWHwqrRWabc7AMCfuJvELbgksVUMqi0R+BU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
