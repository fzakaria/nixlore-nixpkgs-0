From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iniparse: 0.5 -> 0.5.2
Date: Mon, 02 Nov 2026 08:34:40 +0000
Message-ID: <582137.patch.dba1ce161a2e@nixpkgs.nixlore.dev>
In-Reply-To: <582137@nixpkgs.nixlore.dev>
References: <582137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582137/commits/dba1ce161a2eac59f992c8463c506e4f9d9ad66c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iniparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iniparse/default.nix b/pkgs/development/python-modules/iniparse/default.nix
index ca7676e826fd..47f9c562fa7f 100644
--- a/pkgs/development/python-modules/iniparse/default.nix
+++ b/pkgs/development/python-modules/iniparse/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "iniparse";
-  version = "0.5";
+  version = "0.5.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ky5SOdUm56y1BAF7twe+ZwGaxCimkyNo5oUWkQk6qEI=";
+    hash = "sha256-T0/QCdSeQpCnIem8VxZxnpp2fJx/3D1+vEA+8zedYSk=";
   };
 
   checkPhase = ''
