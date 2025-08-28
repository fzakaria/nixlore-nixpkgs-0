From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cashaddress: 1.0.6-unstable-2019-05-15 -> 1.0.5
Date: Thu, 28 Aug 2025 06:19:40 +0000
Message-ID: <437802.patch.5f00b3565073@nixpkgs.nixlore.dev>
In-Reply-To: <437802@nixpkgs.nixlore.dev>
References: <437802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437802/commits/5f00b35650738a00a3ffc0194858a496f5d5eb7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cashaddress/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cashaddress/default.nix b/pkgs/development/python-modules/cashaddress/default.nix
index 433bacc750d1..66569b3295df 100644
--- a/pkgs/development/python-modules/cashaddress/default.nix
+++ b/pkgs/development/python-modules/cashaddress/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "cashaddress";
-  version = "1.0.6-unstable-2019-05-15";
+  version = "1.0.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
