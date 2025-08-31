From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opuslib: 3.0.3 -> 3.0.1
Date: Sun, 31 Aug 2025 06:15:46 +0000
Message-ID: <438817.patch.3786d2c3dd5c@nixpkgs.nixlore.dev>
In-Reply-To: <438817@nixpkgs.nixlore.dev>
References: <438817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438817/commits/3786d2c3dd5c9fe72bf1860a8f74e5b0f2d34af8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opuslib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opuslib/default.nix b/pkgs/development/python-modules/opuslib/default.nix
index 02d2caa52373..482c9699687d 100644
--- a/pkgs/development/python-modules/opuslib/default.nix
+++ b/pkgs/development/python-modules/opuslib/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "opuslib";
-  version = "3.0.3";
+  version = "3.0.1";
   pyproject = true;
 
   disabled = isPy27;
