From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.httpx2: 2.2.0 -> 2.3.0
Date: Thu, 30 Jul 2026 21:37:25 +0000
Message-ID: <547558.patch.380ab8726529@nixpkgs.nixlore.dev>
In-Reply-To: <547558@nixpkgs.nixlore.dev>
References: <547558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547558/commits/380ab8726529536f47ca24d0ddc5e059c4709dc9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/httpx2/blob/v2.3.0/src/httpx2/CHANGELOG.md
(cherry picked from commit 69a1bf8610f8e291ed3b84e763110ec1c1360a69)
---
 pkgs/development/python-modules/httpx2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
index 82f5a2acd0fd..9e73b584f276 100644
--- a/pkgs/development/python-modules/httpx2/default.nix
+++ b/pkgs/development/python-modules/httpx2/default.nix
@@ -40,14 +40,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpx2";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "httpx2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RdoMDF5XVOkb4JCmytdF0JmBfTUcHuM1N+SD8r+RNiU=";
+    hash = "sha256-cW6meHx6VBMz5r/lXCKKK7Sq4e2nk+n1A5YTNtR2kB4=";
   };
 
   postPatch = ''
