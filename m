From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonrpclib-pelix: 0.4.3.4 -> 1.0.0
Date: Mon, 10 Nov 2025 10:34:38 +0000
Message-ID: <460308.patch.3ba46c3197f4@nixpkgs.nixlore.dev>
In-Reply-To: <460308@nixpkgs.nixlore.dev>
References: <460308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460308/commits/3ba46c3197f40f94a0314708bf10b665888357a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpclib-pelix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index ea241918cdbc..2cb170527d3a 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "jsonrpclib-pelix";
-  version = "0.4.3.4";
+  version = "1.0.0";
   pyproject = true;
   build-system = [ hatchling ];
 
   src = fetchPypi {
     pname = "jsonrpclib_pelix";
     inherit version;
-    hash = "sha256-6C1vTakHp9ER75P9I2HIwgt50ki+T+mWeOCGJqqPy+8=";
+    hash = "sha256-Wx6hTabjcdur7bGr7QqLoc9ZZCg1DNnQGI88bGyO94Q=";
   };
 
   doCheck = false; # test_suite="tests" in setup.py but no tests in pypi.
