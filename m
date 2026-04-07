From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bk7231tools: 2.1.0 -> 2.1.2
Date: Tue, 07 Apr 2026 07:58:33 +0000
Message-ID: <507516.patch.7ce2561f430d@nixpkgs.nixlore.dev>
In-Reply-To: <507516@nixpkgs.nixlore.dev>
References: <507516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507516/commits/7ce2561f430d1fda81a54d30da8c666b2baa02d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bk7231tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bk7231tools/default.nix b/pkgs/development/python-modules/bk7231tools/default.nix
index 1bbb1ef4cdcf..d5de00215907 100644
--- a/pkgs/development/python-modules/bk7231tools/default.nix
+++ b/pkgs/development/python-modules/bk7231tools/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "bk7231tools";
-  version = "2.1.0";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tuya-cloudcutter";
     repo = "bk7231tools";
     tag = "v${version}";
-    hash = "sha256-+gjcXSkPb6BI3rSZekGWgQcFtAN23tyvZLEKQvtUlFU=";
+    hash = "sha256-CXX4BcdlUQHPtZYggCn0LaqqEDCWXI7LRZnCWsja+SY=";
   };
 
   pythonRelaxDeps = [
