From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/52] galene-stream: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:21 +0000
Message-ID: <564645.patch.fcc5ad099740@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/fcc5ad09974027525627fa971e3b6c6ea1b6a3d7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene-stream/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
index 245b87ff310b..611c7ef01462 100644
--- a/pkgs/by-name/ga/galene-stream/package.nix
+++ b/pkgs/by-name/ga/galene-stream/package.nix
@@ -31,8 +31,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail 'await websockets.connect(status["endpoint"], ssl=ssl_context)' 'await websockets.connect(status["endpoint"], ssl=None if self.insecure else ssl_context)'
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook3
