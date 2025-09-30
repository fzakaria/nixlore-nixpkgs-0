From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.wagtail: 7.1 -> 7.1.1
Date: Tue, 30 Sep 2025 21:30:30 +0000
Message-ID: <447586.patch.b571594fe228@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/b571594fe22803bfe310a71294d769ac8e9ce4a2
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wagtail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 18e4aba217eb..888375a07d14 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "wagtail";
-  version = "7.1";
+  version = "7.1.1";
   pyproject = true;
 
   # The GitHub source requires some assets to be compiled, which in turn
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   # until https://github.com/wagtail/wagtail/pull/13136 gets merged.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4d4q+Ctiy/TTt3qTxVd5vGetezF5trT4JOxPIU1XDAE=";
+    hash = "sha256-e90eWww0VDeYXAHwp/YKYX5114jzfH2DlVj05qElGvk=";
   };
 
   build-system = [
