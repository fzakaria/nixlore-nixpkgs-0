From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autograd: 1.8.0 -> 1.9.0
Date: Thu, 25 Jun 2026 16:40:10 +0000
Message-ID: <535327.patch.ad88330f7f92@nixpkgs.nixlore.dev>
In-Reply-To: <535327@nixpkgs.nixlore.dev>
References: <535327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535327/commits/ad88330f7f9217e52e2f6f6d1376cb11c8b95a37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autograd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autograd/default.nix b/pkgs/development/python-modules/autograd/default.nix
index 94308d30387f..a67792111af7 100644
--- a/pkgs/development/python-modules/autograd/default.nix
+++ b/pkgs/development/python-modules/autograd/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "autograd";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HIPS";
     repo = "autograd";
     tag = "v${version}";
-    hash = "sha256-k4rcalwznKS2QvmyTLra+ciWFifnILW/DDdB8D+clxQ=";
+    hash = "sha256-R9l+k4qkxlBW4z4ly0H5wfg4mX7kZv41hZlykMKKui0=";
   };
 
   postPatch = ''
