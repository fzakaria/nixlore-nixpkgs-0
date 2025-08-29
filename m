From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-aodhclient: 3.7.1 -> 3.9.1
Date: Fri, 29 Aug 2025 18:20:35 +0000
Message-ID: <438343.patch.4c870bc517b5@nixpkgs.nixlore.dev>
In-Reply-To: <438343@nixpkgs.nixlore.dev>
References: <438343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438343/commits/4c870bc517b51c65aafc0e43f5c16adcd4fbdec1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-aodhclient/default.nix         | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-aodhclient/default.nix b/pkgs/development/python-modules/python-aodhclient/default.nix
index 2038d9a404dc..60432f3f033a 100644
--- a/pkgs/development/python-modules/python-aodhclient/default.nix
+++ b/pkgs/development/python-modules/python-aodhclient/default.nix
@@ -13,7 +13,6 @@
   osprofiler,
   pbr,
   pyparsing,
-  pythonOlder,
   setuptools,
   sphinxHook,
   stestr,
@@ -21,16 +20,14 @@
 
 buildPythonPackage rec {
   pname = "python-aodhclient";
-  version = "3.7.1";
+  version = "3.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-aodhclient";
     tag = version;
-    hash = "sha256-99oErtl1clqsMx/ZOTJZ4sNOUqiE2t/NtDQDrZaIV3Y=";
+    hash = "sha256-ymOMCHhntoWr3mROI1M/PN7oWWaDTN58Z9xb97qnP+w=";
   };
 
   env.PBR_VERSION = version;
@@ -73,7 +70,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aodhclient" ];
 
   meta = {
-    homepage = "https://opendev.org/openstack/python-aodhclient";
+    homepage = "https://github.com/openstack/python-aodhclient";
     description = "Client library for OpenStack Aodh API";
     license = lib.licenses.asl20;
     mainProgram = "aodh";
