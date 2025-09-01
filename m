From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bbox: 0.9.4 -> 0.9.2
Date: Mon, 01 Sep 2025 07:39:49 +0000
Message-ID: <439098.patch.a3eb865f5ee0@nixpkgs.nixlore.dev>
In-Reply-To: <439098@nixpkgs.nixlore.dev>
References: <439098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439098/commits/a3eb865f5ee049d36e7cdc61a802225ac63e3d0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index 41f3717c6516..460e8ec218d5 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage {
   pname = "bbox";
-  version = "0.9.4";
+  version = "0.9.2";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
