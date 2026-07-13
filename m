From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.virtualenv: 21.2.4 -> 21.6.1
Date: Mon, 13 Jul 2026 09:36:50 +0000
Message-ID: <541370.patch.2bd3200bbc22@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/2bd3200bbc2209e200883ef21f531e6c9f7fb126
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/virtualenv/blob/21.6.1/docs/changelog.rst
---
 pkgs/development/python-modules/virtualenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index dbdb04131e0d..ffdd174c3b66 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "virtualenv";
-  version = "21.2.4";
+  version = "21.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "virtualenv";
     tag = version;
-    hash = "sha256-3Ed2h5zzjpm+D1fQW2urWYcO/6sFGuZtueQxUnIu3MY=";
+    hash = "sha256-8LOmA1Mhfqbl3hsGZa8tQutjfjEVeDlpOKyVut5rDVI=";
   };
 
   build-system = [
