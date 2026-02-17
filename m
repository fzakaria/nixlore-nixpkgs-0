From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freenet: 01505 -> 01506
Date: Tue, 17 Feb 2026 10:49:29 +0000
Message-ID: <491348.patch.6bbbb7ececc8@nixpkgs.nixlore.dev>
In-Reply-To: <491348@nixpkgs.nixlore.dev>
References: <491348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491348/commits/6bbbb7ececc8b44eba2abce4b48d487a4c598eb9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hyphanet/fred/releases/tag/build01506

Diff: https://github.com/hyphanet/fred/compare/build01505...build01506
(cherry picked from commit b147dd6f3d94fee12578e9949f5e87cb2f7f5f23)
---
 pkgs/by-name/fr/freenet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freenet/package.nix b/pkgs/by-name/fr/freenet/package.nix
index 5b09efaafd89..c63e58b7fe6d 100644
--- a/pkgs/by-name/fr/freenet/package.nix
+++ b/pkgs/by-name/fr/freenet/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "freenet";
-  version = "01505";
+  version = "01506";
 
   src = fetchFromGitHub {
     owner = "hyphanet";
     repo = "fred";
     tag = "build${version}";
-    hash = "sha256-0ffYQ+8hZqFLjMk6A2rapKZsz/lZNpbG6K0wDqBSdY8=";
+    hash = "sha256-MmI/e/Sh4WeSSw2//xpmJtF5/oC9+eauXnTMLuojb2A=";
   };
 
   nativeBuildInputs = [
