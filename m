From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-wrap: use pname instead of name
Date: Mon, 10 Aug 2026 09:17:51 +0000
Message-ID: <551064.patch.15696e891988@nixpkgs.nixlore.dev>
In-Reply-To: <551064@nixpkgs.nixlore.dev>
References: <551064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551064/commits/15696e8919884381e6fb6b940fe9c1044631d305
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-wrap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-wrap/default.nix b/pkgs/development/compilers/elm/packages/elm-wrap/default.nix
index c7138ed8913f..59d48fdbeec5 100644
--- a/pkgs/development/compilers/elm/packages/elm-wrap/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-wrap/default.nix
@@ -9,7 +9,7 @@
   lib,
 }:
 stdenv.mkDerivation rec {
-  name = "elm-wrap";
+  pname = "elm-wrap";
   version = "1.0.1";
 
   src = fetchFromGitHub {
