From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.faraday-plugins: 1.24.1 -> 1.25.0
Date: Sun, 03 Aug 2025 21:04:26 +0000
Message-ID: <430759.patch.1dab275ca475@nixpkgs.nixlore.dev>
In-Reply-To: <430759@nixpkgs.nixlore.dev>
References: <430759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430759/commits/1dab275ca475db736ce3bce5b1bdc3d862d5e030
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/infobyte/faraday_plugins/releases/tag/1.25.0
---
 .../python-modules/faraday-plugins/default.nix           | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
index cd88034051cc..58f7a0e3f984 100644
--- a/pkgs/development/python-modules/faraday-plugins/default.nix
+++ b/pkgs/development/python-modules/faraday-plugins/default.nix
@@ -8,9 +8,9 @@
   html2text,
   lxml,
   markdown,
+  pandas,
   pytestCheckHook,
   python-dateutil,
-  pythonOlder,
   pytz,
   requests,
   setuptools,
@@ -21,16 +21,14 @@
 
 buildPythonPackage rec {
   pname = "faraday-plugins";
-  version = "1.24.1";
+  version = "1.25.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday_plugins";
     tag = version;
-    hash = "sha256-CTBEerFfqE9zRTe6l7IDKXOP+WVEPYdNMuMk2PBkkdw=";
+    hash = "sha256-VkpwTHPpM1cS5HT5zE3gB25zWOTIVaZdPKNgQFJHO/Q=";
   };
 
   postPatch = ''
@@ -47,6 +45,7 @@ buildPythonPackage rec {
     html2text
     lxml
     markdown
+    pandas
     python-dateutil
     pytz
     requests
