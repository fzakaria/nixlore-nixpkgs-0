From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyphen: 0.17.2 -> 0.18.1
Date: Sun, 16 Aug 2026 09:00:52 +0000
Message-ID: <553261.patch.6fb9c192f912@nixpkgs.nixlore.dev>
In-Reply-To: <553261@nixpkgs.nixlore.dev>
References: <553261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553261/commits/6fb9c192f91240b8571d2c090b092f03928916ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyphen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index cea8f7acfc0a..720e962ddcd9 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyphen";
-  version = "0.17.2";
+  version = "0.18.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9gZHqcmzDsbFmRAJevgrxd0tNldrkY5EFI2LB+87SqM=";
+    hash = "sha256-265vu+TwHLIGEItDVz2FfGcQe+nQ446xsI1voiEGNKc=";
   };
 
   build-system = [ flit-core ];
