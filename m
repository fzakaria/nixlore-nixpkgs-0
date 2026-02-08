From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdavclient3: 3.14.6 -> 3.14.7
Date: Sun, 08 Feb 2026 05:24:45 +0000
Message-ID: <488216.patch.b04692e6268d@nixpkgs.nixlore.dev>
In-Reply-To: <488216@nixpkgs.nixlore.dev>
References: <488216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488216/commits/b04692e6268d1697b5d1fd7d5d53b91b0e7811be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webdavclient3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webdavclient3/default.nix b/pkgs/development/python-modules/webdavclient3/default.nix
index 3377bd16eb95..c4c14d3d997b 100644
--- a/pkgs/development/python-modules/webdavclient3/default.nix
+++ b/pkgs/development/python-modules/webdavclient3/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "webdavclient3";
-  version = "3.14.6";
+  version = "3.14.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ezhov-evgeny";
     repo = "webdav-client-python-3";
     tag = "v${version}";
-    hash = "sha256-vtZTBfq3PVrapv3ivYc18+71y7SPpJ+Mwk5qGe/DdTM=";
+    hash = "sha256-On2vCV3iLxqLYKaiUkwry/lZFjhzlAlU2OYYq/7rrcE=";
   };
 
   build-system = [ setuptools ];
