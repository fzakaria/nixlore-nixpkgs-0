From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.miou:_0.5.5_=E2=86=92_0.8.0?=
Date: Wed, 06 May 2026 02:20:43 +0000
Message-ID: <517109.patch.827c1a8ff907@nixpkgs.nixlore.dev>
In-Reply-To: <517109@nixpkgs.nixlore.dev>
References: <517109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517109/commits/827c1a8ff9070659632ae883c79b3279afef4fe1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/miou/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/miou/default.nix b/pkgs/development/ocaml-modules/miou/default.nix
index bc0423ab20d1..0557daab4f82 100644
--- a/pkgs/development/ocaml-modules/miou/default.nix
+++ b/pkgs/development/ocaml-modules/miou/default.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "miou";
-  version = "0.5.5";
+  version = "0.8.0";
 
-  minimalOCamlVersion = "5.0.0";
+  minimalOCamlVersion = "5.1";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/miou/releases/download/v${finalAttrs.version}/miou-${finalAttrs.version}.tbz";
-    hash = "sha256-YJZ/nlqpxW77mhcamtCMx5d6/f9MVVBv1QCOz55EyuA=";
+    hash = "sha256-jMBfd6I2gKUqMAjUYa/tOyEMKcbMzazREyMsQbq3ifo=";
   };
 
   buildInputs = [ dune-configurator ];
