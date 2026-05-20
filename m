From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperglot: 0.7.3 -> 0.8.1
Date: Wed, 20 May 2026 21:08:09 +0000
Message-ID: <522383.patch.262080cc405a@nixpkgs.nixlore.dev>
In-Reply-To: <522383@nixpkgs.nixlore.dev>
References: <522383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522383/commits/262080cc405a0ee42eebf53c748d8807e7f362a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperglot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyperglot/default.nix b/pkgs/development/python-modules/hyperglot/default.nix
index 1722f06a28ce..2452495bf329 100644
--- a/pkgs/development/python-modules/hyperglot/default.nix
+++ b/pkgs/development/python-modules/hyperglot/default.nix
@@ -12,12 +12,12 @@
 }:
 buildPythonApplication rec {
   pname = "hyperglot";
-  version = "0.7.3";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Pd9Yxmv9a1T2xV03q2U1m1laHE3WifHwmnGBfTTCSxM=";
+    hash = "sha256-Y2TPW1NabBbOMcFoaHYksLoFMWT9xHaY+7v/kfUOkmM=";
   };
 
   dependencies = [
