From: "Shun Ueda" <me@shu.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune: 3.21.1 -> 3.22.1
Date: Thu, 19 Mar 2026 06:09:37 +0000
Message-ID: <501225.patch.25c17693d64a@nixpkgs.nixlore.dev>
In-Reply-To: <501225@nixpkgs.nixlore.dev>
References: <501225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501225/commits/25c17693d64a5526f696ee23dd522fd337772f77
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dune/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dune/package.nix b/pkgs/by-name/du/dune/package.nix
index 2a5b9122740a..0c691af2b96b 100644
--- a/pkgs/by-name/du/dune/package.nix
+++ b/pkgs/by-name/du/dune/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   buildPackages,
-  version ? "3.21.1",
+  version ? "3.22.1",
 }:
 let
   # needed for pkgsStatic
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
       "https://github.com/ocaml/dune/releases/download/${version}/dune-${sfx}${version}.tbz";
     hash =
       {
-        "3.21.1" = "sha256-hPeoLG2ApxJPOEfppInoDPvq+3vtNXOsAShu9W/QjZQ=";
+        "3.22.1" = "sha256:1za79mc2x2nwz45dlkad272pls7x4i02khn2hrl45v1jdhwrh2qc";
         "2.9.3" = "sha256:1ml8bxym8sdfz25bx947al7cvsi2zg5lcv7x9w6xb01cmdryqr9y";
       }
       ."${version}";
