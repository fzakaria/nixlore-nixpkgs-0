From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mailsuite: 1.10.1 -> 1.11.2
Date: Fri, 26 Dec 2025 20:23:05 +0000
Message-ID: <474423.patch.151db0a3942e@nixpkgs.nixlore.dev>
In-Reply-To: <474423@nixpkgs.nixlore.dev>
References: <474423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474423/commits/151db0a3942ea7b7bd3105cc6e7518dfe9de987b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailsuite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
index ccdba459a699..c402453f7e42 100644
--- a/pkgs/development/python-modules/mailsuite/default.nix
+++ b/pkgs/development/python-modules/mailsuite/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "mailsuite";
-  version = "1.10.1";
+  version = "1.11.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+QPGSQQZaUjDmTGhZZoyTGegKV9DBqrgnxdQpEgszrI=";
+    hash = "sha256-ilcOH27lVKhh/xFO/dkWZkwtx6wPYrKTWR3n1xqoUdk=";
   };
 
   pythonRelaxDeps = [ "mail-parser" ];
