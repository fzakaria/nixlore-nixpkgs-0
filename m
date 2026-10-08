From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.imageio: 2.37.2 -> 2.38.0
Date: Thu, 08 Oct 2026 05:40:30 +0000
Message-ID: <571616.patch.010ba0c17690@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616/commits/010ba0c176909d4579c71ead4b8c25e0352de0ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/imageio/imageio/blob/v2.38.0/CHANGELOG.md
---
 pkgs/development/python-modules/imageio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index ac008f45da4f..ea31a3c95c6a 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -43,14 +43,14 @@ in
 
 buildPythonPackage rec {
   pname = "imageio";
-  version = "2.37.2";
+  version = "2.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "imageio";
     repo = "imageio";
     tag = "v${version}";
-    hash = "sha256-8wKTcmnep67zBMYgd6Gpr3wRCIrzYaqfytL1o7iBNAk=";
+    hash = "sha256-gSQLSIDygNUUofKKdrAxIUJr859G1tdPKkMKZGP5wyY=";
   };
 
   postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
