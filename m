From: "dmadisetti" <dmadisetti@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marimo: 0.23.4 -> 0.23.6
Date: Mon, 18 May 2026 19:13:03 +0000
Message-ID: <521675.patch.410835d8404a@nixpkgs.nixlore.dev>
In-Reply-To: <521675@nixpkgs.nixlore.dev>
References: <521675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521675/commits/410835d8404aa272a4d44bb29a4ed9a253b910ab
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index bfd9a7fe1d26..5a078d19f18d 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -32,13 +32,13 @@
 }:
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.23.4";
+  version = "0.23.6";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jl8b14pzywTXdeZQRzz6t0UwO+dG8UGjZU3NJG3ipOY=";
+    hash = "sha256-1jru7h6ep8rHm/JTDaupFRmRU9zk0Vb63nVGR0Z508o=";
   };
 
   build-system = [ uv-build ];
