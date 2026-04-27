From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hydrus-api: 5.1.1 -> 5.3.0
Date: Mon, 27 Apr 2026 20:06:51 +0000
Message-ID: <514171.patch.75019e40f83e@nixpkgs.nixlore.dev>
In-Reply-To: <514171@nixpkgs.nixlore.dev>
References: <514171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514171/commits/75019e40f83eecfa4f4eedf68e816ece57434efc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hydrus-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hydrus-api/default.nix b/pkgs/development/python-modules/hydrus-api/default.nix
index 472f08d44738..2e65a714b47d 100644
--- a/pkgs/development/python-modules/hydrus-api/default.nix
+++ b/pkgs/development/python-modules/hydrus-api/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "hydrus-api";
-  version = "5.1.1";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "hydrus_api";
     inherit version;
-    hash = "sha256-oA3DbdX+MRZiInCKXurBdKlUFQ4jeU+jHr9NxMEHQmI=";
+    hash = "sha256-Xq27pMVj2JkcHLvFzVDKL9KNOjTxZ3yH5+RVcVMzKJc=";
   };
 
   build-system = [ poetry-core ];
