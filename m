From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/49] python3Packages.nixl: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:35 +0000
Message-ID: <575230.patch.2d0716560bed@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/2d0716560bedf94baa3491066447fd93e67e18bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nixl/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/nixl/default.nix b/pkgs/development/python-modules/nixl/default.nix
index 0fcf38c6ec4c..cd8c42a15f89 100644
--- a/pkgs/development/python-modules/nixl/default.nix
+++ b/pkgs/development/python-modules/nixl/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage.override { inherit (nixl) stdenv; } (finalAttrs: {
     pname
     version
     src
-    __structuredAttrs
-    strictDeps
     nativeBuildInputs
     dontUseCmakeConfigure
     buildInputs
