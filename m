From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lockbook-desktop: 26.10.30 -> 26.11.5
Date: Fri, 06 Nov 2026 22:38:34 +0000
Message-ID: <584187.patch.502d108c9db7@nixpkgs.nixlore.dev>
In-Reply-To: <584187@nixpkgs.nixlore.dev>
References: <584187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584187/commits/502d108c9db7d7ef951aaeeec096d0dae08fff4e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d04b0cf3c03a0b5af76723e7a131355b29f3185)
---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index fecea208ba55..a1f7a71d87e3 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook-desktop";
-  version = "26.10.30";
+  version = "26.11.5";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-97zEZcZocX/NkeNx1gg9ZDyhKUd0eqZ+NGohAjPccJk=";
+    hash = "sha256-zBIWu++x02T1IhTvyMHFZ97sBee6kbTG+LOC24GLNt8=";
   };
 
-  cargoHash = "sha256-8WuXXfFff6+Fu2xeR4QYClHUgXaO6uIZqE+0sTwF+VI=";
+  cargoHash = "sha256-37YPok26MmLBs3yN+mOK5T/JJ+BxJpTFjKNoREqXxEw=";
 
   nativeBuildInputs = [
     pkg-config
