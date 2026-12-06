From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonrpc-base: 2.2.0 -> 2.3.0
Date: Sun, 06 Dec 2026 09:04:05 +0000
Message-ID: <598257.patch.124de0883503@nixpkgs.nixlore.dev>
In-Reply-To: <598257@nixpkgs.nixlore.dev>
References: <598257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598257/commits/124de08835030855e3161d58f1bce4065a272ae7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpc-base/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpc-base/default.nix b/pkgs/development/python-modules/jsonrpc-base/default.nix
index 9704fa3b769d..640b9e304da2 100644
--- a/pkgs/development/python-modules/jsonrpc-base/default.nix
+++ b/pkgs/development/python-modules/jsonrpc-base/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jsonrpc-base";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emlove";
     repo = "jsonrpc-base";
     tag = version;
-    hash = "sha256-AbpuAW+wuGc+Vj4FDFlyB2YbiwDxPLuyAGiNcmGU+Ss=";
+    hash = "sha256-6+j+k4Ka7dijtwzMhe6nneRaTgaE2iE6+GfHzooeQDM=";
   };
 
   nativeBuildInputs = [ setuptools ];
