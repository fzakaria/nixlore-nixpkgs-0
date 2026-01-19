From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kbcstorage: 0.9.4 -> 0.9.5
Date: Mon, 19 Jan 2026 22:53:24 +0000
Message-ID: <481783.patch.4f76b6eb7b82@nixpkgs.nixlore.dev>
In-Reply-To: <481783@nixpkgs.nixlore.dev>
References: <481783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481783/commits/4f76b6eb7b8213be8bf63a665989c20954afcf1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kbcstorage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kbcstorage/default.nix b/pkgs/development/python-modules/kbcstorage/default.nix
index 2ca09d1f727b..85a1d6c095e4 100644
--- a/pkgs/development/python-modules/kbcstorage/default.nix
+++ b/pkgs/development/python-modules/kbcstorage/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "sapi-python-client";
-  version = "0.9.4";
+  version = "0.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keboola";
     repo = "sapi-python-client";
     tag = version;
-    hash = "sha256-FlafM42CVlYtJGFToLIjg0RKhwJ0/oVvGd3T8PNwhOI=";
+    hash = "sha256-i+SI5F48C90Af04boedEk72obctHp9PJIv8m0ewpGR0=";
   };
 
   postPatch = ''
