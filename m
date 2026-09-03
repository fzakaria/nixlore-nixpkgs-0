From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nethsm: 2.1.1 -> 3.0.0
Date: Thu, 03 Sep 2026 09:53:40 +0000
Message-ID: <559476.patch.2871fb64507f@nixpkgs.nixlore.dev>
In-Reply-To: <559476@nixpkgs.nixlore.dev>
References: <559476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559476/commits/2871fb64507f89331023ffeaf95893ff325ed004
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v2.1.2
https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v3.0.0
---
 pkgs/development/python-modules/nethsm/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
index fda4f56a015f..dfa72febb4f6 100644
--- a/pkgs/development/python-modules/nethsm/default.nix
+++ b/pkgs/development/python-modules/nethsm/default.nix
@@ -7,21 +7,20 @@
   poetry-core,
   pycryptodome,
   pytestCheckHook,
-  python-dateutil,
   typing-extensions,
   urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "nethsm";
-  version = "2.1.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nethsm-sdk-py";
     tag = "v${version}";
-    hash = "sha256-1bU3C8dlErDpHQIqsEabi92VPC91/wTNvZnx2dDHcmw=";
+    hash = "sha256-kOZ/kNvYlnKi/ojv4b4ZGmNZqARZPAT0g12xi6gw39E=";
   };
 
   pythonRelaxDeps = true;
@@ -31,7 +30,6 @@ buildPythonPackage rec {
   dependencies = [
     certifi
     cryptography
-    python-dateutil
     typing-extensions
     urllib3
   ];
