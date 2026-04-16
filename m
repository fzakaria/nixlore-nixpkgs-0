From: "Ruya" <junaidtitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] cozempic: 1.8.14 -> 1.8.16
Date: Thu, 16 Apr 2026 08:57:10 +0000
Message-ID: <510534.patch.bbd4d6df407f@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/bbd4d6df407f57a9a6a02ca90b7b0b23fb044108
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index bc86f5e07e17..7cfd1566319c 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.14";
+  version = "1.8.16";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nJg6+szDefUFpMDXASUBtaWhD5LA+deFzq0Fg2ANPf4=";
+    hash = "sha256-zx/4XZLWYFIdtWehHt5mra4mGcr76raivopBk3G0NL8=";
   };
 
   build-system = [ python3Packages.setuptools ];
