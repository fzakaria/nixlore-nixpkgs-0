From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.miou: 0.10.0 -> 0.10.3
Date: Fri, 18 Sep 2026 04:30:37 +0000
Message-ID: <564435.patch.532eaa3a32cc@nixpkgs.nixlore.dev>
In-Reply-To: <564435@nixpkgs.nixlore.dev>
References: <564435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564435/commits/532eaa3a32cc1ad47d3119801acc88b04ec5bd0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/miou/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/miou/default.nix b/pkgs/development/ocaml-modules/miou/default.nix
index 962a2189598e..99c75341e781 100644
--- a/pkgs/development/ocaml-modules/miou/default.nix
+++ b/pkgs/development/ocaml-modules/miou/default.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "miou";
-  version = "0.10.0";
+  version = "0.10.3";
 
   minimalOCamlVersion = "5.2";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/miou/releases/download/v${finalAttrs.version}/miou-${finalAttrs.version}.tbz";
-    hash = "sha256-vxlUxvZqydMGs7T5SLGfWdLDJyE6+TDhnZ+8c/E0+hg=";
+    hash = "sha256-xIZSrtgp0bKTSDLHUKO+PGdSYBeu9C7vs7PpqDkpnLs=";
   };
 
   buildInputs = [ dune-configurator ];
