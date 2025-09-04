From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-troveclient: 8.8.0 -> 8.9.0
Date: Thu, 04 Sep 2025 20:04:37 +0000
Message-ID: <440243.patch.3aa1cc7d0949@nixpkgs.nixlore.dev>
In-Reply-To: <440243@nixpkgs.nixlore.dev>
References: <440243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440243/commits/3aa1cc7d0949856e1948ac03869aaa20e41ada85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-troveclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-troveclient/default.nix b/pkgs/development/python-modules/python-troveclient/default.nix
index 1b87fe41f48b..22b1b940ceb5 100644
--- a/pkgs/development/python-modules/python-troveclient/default.nix
+++ b/pkgs/development/python-modules/python-troveclient/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "python-troveclient";
-  version = "8.8.0";
+  version = "8.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "openstack";
     repo = "python-troveclient";
     tag = version;
-    hash = "sha256-WBMXSZhkrKlEkVpy56zdBRzspUjUsj0dQ4OR250Fo+s=";
+    hash = "sha256-iyCI/0He2vG6VNBCQ9sbQoUYkgn6ciWrnfACQDKuJ6M=";
   };
 
   env.PBR_VERSION = version;
