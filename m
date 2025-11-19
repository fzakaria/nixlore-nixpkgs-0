From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.btrees: 6.2 -> 6.3
Date: Wed, 19 Nov 2025 21:44:20 +0000
Message-ID: <463300.patch.4213951931df@nixpkgs.nixlore.dev>
In-Reply-To: <463300@nixpkgs.nixlore.dev>
References: <463300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463300/commits/4213951931df1bc119d0b7b11ef8c80e5ea8e2f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btrees/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btrees/default.nix b/pkgs/development/python-modules/btrees/default.nix
index 8e25d0bd94d2..9213248b67cb 100644
--- a/pkgs/development/python-modules/btrees/default.nix
+++ b/pkgs/development/python-modules/btrees/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "btrees";
-  version = "6.2";
+  version = "6.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SnxwN2aEfrD6tYrpudacyAWIy/1uNFcrur1FU+B5/is=";
+    hash = "sha256-Fga9/6erKMaACYRUC2le7oSPbhWwFF2Fj/SwxiZOjtI=";
   };
 
   build-system = [ setuptools ];
