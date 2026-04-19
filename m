From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] marimo: 0.21.1 -> 0.23.1
Date: Sun, 19 Apr 2026 11:44:38 +0000
Message-ID: <511368.patch.3d71989d362a@nixpkgs.nixlore.dev>
In-Reply-To: <511368@nixpkgs.nixlore.dev>
References: <511368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511368/commits/3d71989d362ab3a8d30bc92d14dea5edba365d39
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 49e67171bae4..280d39d5fb60 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -31,13 +31,13 @@
 }:
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.21.1";
+  version = "0.23.1";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0YzuyKyptOHe9gJH4avi/sR2q+71Hi0NXRB56jf4b1U=";
+    hash = "sha256-wcHthZz6xF9LtU/ogvxpQawis7S3pFBSheYTngMh+IY=";
   };
 
   build-system = [ uv-build ];
