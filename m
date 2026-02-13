From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbdime: 4.0.3 -> 4.0.4
Date: Fri, 13 Feb 2026 06:07:29 +0000
Message-ID: <490016.patch.ff73e059199f@nixpkgs.nixlore.dev>
In-Reply-To: <490016@nixpkgs.nixlore.dev>
References: <490016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490016/commits/ff73e059199f57a4161376a6af2823ce6d9dbd47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbdime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index c43652d4d1fa..976ef5b04051 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -29,12 +29,12 @@
 
 buildPythonPackage rec {
   pname = "nbdime";
-  version = "4.0.3";
+  version = "4.0.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YqtQp1goJSPEUBFEufMUIh27rtBAPBL9cPak/MUy7CQ=";
+    hash = "sha256-jNJez+61EF1WMjfX9k60dIBY+6m7qas4kqH/YeF3zhY=";
   };
 
   build-system = [
