From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: 26.10.15 -> 26.10.30
Date: Mon, 02 Nov 2026 17:21:03 +0000
Message-ID: <582323.patch.d7feb738e39d@nixpkgs.nixlore.dev>
In-Reply-To: <582323@nixpkgs.nixlore.dev>
References: <582323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582323/commits/d7feb738e39d65286ab1ff17806c134f16366448
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91f6abb98a5f412473da7015e283538d202bf013)
---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index 9fcf56ca052b..fecea208ba55 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook-desktop";
-  version = "26.10.15";
+  version = "26.10.30";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-oJsVqsDA1aAsosBXQukZlwb2TSiThFf2HFuNIW4/YJo=";
+    hash = "sha256-97zEZcZocX/NkeNx1gg9ZDyhKUd0eqZ+NGohAjPccJk=";
   };
 
-  cargoHash = "sha256-HJfaB4XsED1V7JI0z3QWdQvTq2VdY+DoOH2yI6h/jlo=";
+  cargoHash = "sha256-8WuXXfFff6+Fu2xeR4QYClHUgXaO6uIZqE+0sTwF+VI=";
 
   nativeBuildInputs = [
     pkg-config
