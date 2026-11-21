From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.pylibjpeg-data: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:17 +0000
Message-ID: <591501.patch.5c99594d1944@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/5c99594d19448e70b1fcfd73123d5a22236082e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibjpeg-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-data/default.nix b/pkgs/development/python-modules/pylibjpeg-data/default.nix
index 910ca262ed17..f3a47fc329c4 100644
--- a/pkgs/development/python-modules/pylibjpeg-data/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-data/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   nix-update-script,
-  flit-core,
+  flit-core_3,
 }:
 
 buildPythonPackage {
@@ -18,7 +18,7 @@ buildPythonPackage {
     hash = "sha256-TzhiZ4LCFZX75h3YRrEFO5kRVc5VwTOJd+1VFW3LsaQ=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   doCheck = false; # no tests
 
