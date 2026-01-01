From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python312Packages.paddlex: stop relaxing numpy & pandas
Date: Thu, 01 Jan 2026 08:08:40 +0000
Message-ID: <475820.patch.1e3b1232f0ea@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820/commits/1e3b1232f0ea71503ba13c8fc3cc606d2895e97f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlex/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index 8068b2ff2098..ad83787eb906 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -39,8 +39,6 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
-    "numpy"
-    "pandas"
     "pyyaml"
   ];
 
