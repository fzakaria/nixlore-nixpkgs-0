From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysaunum: 0.6.0 -> 0.7.0
Date: Wed, 06 May 2026 15:01:11 +0000
Message-ID: <517337.patch.af0ac0b31125@nixpkgs.nixlore.dev>
In-Reply-To: <517337@nixpkgs.nixlore.dev>
References: <517337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517337/commits/af0ac0b31125f43395a7429b0e706ebd941d6246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysaunum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysaunum/default.nix b/pkgs/development/python-modules/pysaunum/default.nix
index b3b5c32ba3b6..6289cbc495fd 100644
--- a/pkgs/development/python-modules/pysaunum/default.nix
+++ b/pkgs/development/python-modules/pysaunum/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysaunum";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pysaunum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pyyiuBJ95bnhsM3X/jPdxepP/S0kx3MVJHwKUPXRBzM=";
+    hash = "sha256-+aPDiUJFg/keWElHfKeE5tbC7mT4HzHHLMggmrT3u2c=";
   };
 
   build-system = [ setuptools ];
