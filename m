From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tabulate: 0.9.0.20241207 -> 0.10.0.20260308
Date: Mon, 09 Mar 2026 10:24:52 +0000
Message-ID: <498178.patch.d9589c43a45d@nixpkgs.nixlore.dev>
In-Reply-To: <498178@nixpkgs.nixlore.dev>
References: <498178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498178/commits/d9589c43a45d69636751f3f8c65bb550eb254174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tabulate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index fea8ef565f46..17fda46c0c30 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-tabulate";
-  version = "0.9.0.20241207";
+  version = "0.10.0.20260308";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tabulate";
     inherit version;
-    hash = "sha256-rBrBdHUMCjhd/SSO3GJ5+jKKr06jF5FauHmi7EeDMjA=";
+    hash = "sha256-ck3LEzD/ul9G089uKfRQifzLjoWAHm56ye+xGVv3vqE=";
   };
 
   build-system = [ setuptools ];
