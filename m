From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] ocamlPackages.mustache: remove redundant duneVersion attribute
Date: Mon, 05 Jan 2026 20:59:12 +0000
Message-ID: <477278.patch.8b4297a605d1@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/8b4297a605d133935320e08b257a669c9edb9240
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
(cherry picked from commit 11a30544ee430d1765c9844166864b8d768d9a91)
---
 pkgs/development/ocaml-modules/mustache/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
index c012ee45af13..d2f6da48542c 100644
--- a/pkgs/development/ocaml-modules/mustache/default.nix
+++ b/pkgs/development/ocaml-modules/mustache/default.nix
@@ -11,7 +11,6 @@
 buildDunePackage rec {
   pname = "mustache";
   version = "3.3.0";
-  duneVersion = "3";
   src = fetchFromGitHub {
     owner = "rgrinberg";
     repo = "ocaml-mustache";
