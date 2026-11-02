From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bsdiff4: 1.2.6 -> 1.4.1
Date: Mon, 02 Nov 2026 01:19:49 +0000
Message-ID: <582036.patch.f5d51d73f277@nixpkgs.nixlore.dev>
In-Reply-To: <582036@nixpkgs.nixlore.dev>
References: <582036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582036/commits/f5d51d73f2779b972c2c339c4e9770b8043a9f5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsdiff4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bsdiff4/default.nix b/pkgs/development/python-modules/bsdiff4/default.nix
index 7800d69a3194..aed4d16511ac 100644
--- a/pkgs/development/python-modules/bsdiff4/default.nix
+++ b/pkgs/development/python-modules/bsdiff4/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bsdiff4";
-  version = "1.2.6";
+  version = "1.4.1";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-KrV9AaeLOeKeWszJz+rUEwmC3tncy8QmG9DpxR1rdR0=";
+    hash = "sha256-1m/n1sUOpTOqhgrHZongXPsKP4x71nMN31CJqUj2asU=";
   };
 
   build-system = [ setuptools ];
