From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tar: 3.3.0 -> 3.4.0
Date: Fri, 22 May 2026 08:45:23 +0000
Message-ID: <522959.patch.2fb4d1bb0c0b@nixpkgs.nixlore.dev>
In-Reply-To: <522959@nixpkgs.nixlore.dev>
References: <522959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522959/commits/2fb4d1bb0c0b8eccb8d1d3176f5f791e7ac24e8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tar/default.nix b/pkgs/development/ocaml-modules/tar/default.nix
index 712579e067f4..ffd82ce8dd39 100644
--- a/pkgs/development/ocaml-modules/tar/default.nix
+++ b/pkgs/development/ocaml-modules/tar/default.nix
@@ -8,10 +8,10 @@
 
 buildDunePackage rec {
   pname = "tar";
-  version = "3.3.0";
+  version = "3.4.0";
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-tar/releases/download/v${version}/tar-${version}.tbz";
-    hash = "sha256-89aw1nf9QP0euAvMxgu2EyIDWL5Y9mxfqL8CV/Pl65Y=";
+    hash = "sha256-JW4QQ08cL0B85iDfDkYRii1Kq+iecsZNDclBl7LV8dQ=";
   };
 
   minimalOCamlVersion = "4.08";
