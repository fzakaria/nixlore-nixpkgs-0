From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.pyelectra: 1.2.4 -> 1.2.8
Date: Sat, 10 Oct 2026 16:53:35 +0000
Message-ID: <572549.patch.bfdda0fac3ec@nixpkgs.nixlore.dev>
In-Reply-To: <572549@nixpkgs.nixlore.dev>
References: <572549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572549/commits/bfdda0fac3ec7296ddda401cb01c404c637cd769
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jafar-atili/pyElectra/releases/tag/1.2.8
---
 pkgs/development/python-modules/pyelectra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index 21f143be02a0..0c2b95decac4 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyelectra";
-  version = "1.2.4";
+  version = "1.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jafar-atili";
     repo = "pyelectra";
     tag = version;
-    hash = "sha256-3g+6AXbHMStk77k+1Qh5kgDswUZ8I627YiA/PguUGBg=";
+    hash = "sha256-tSrm4KFzMuYf2VHLsDj5YMF6/aulaujxmnnIludKf08=";
   };
 
   build-system = [ setuptools ];
