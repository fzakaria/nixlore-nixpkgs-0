From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bluecurrent-api: 1.3.3 -> .1.3.3
Date: Mon, 15 Dec 2025 01:51:59 +0000
Message-ID: <470893.patch.849fc12aded4@nixpkgs.nixlore.dev>
In-Reply-To: <470893@nixpkgs.nixlore.dev>
References: <470893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470893/commits/849fc12aded4887a0c6fe36afa48ef81df183e0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bluecurrent-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bluecurrent-api/default.nix b/pkgs/development/python-modules/bluecurrent-api/default.nix
index 4d6cf2ca2a29..2bb0c76ebf3e 100644
--- a/pkgs/development/python-modules/bluecurrent-api/default.nix
+++ b/pkgs/development/python-modules/bluecurrent-api/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "bluecurrent-api";
-  version = "1.3.3";
+  version = ".1.3.3";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "bluecurrent";
     repo = "HomeAssistantAPI";
     tag = "v${version}";
-    hash = "sha256-px4kZOvMUP5aGOQ1uxWnY6w77Woie/hVVdyylW8uSX4=";
+    hash = "sha256-skIsEtmL8WB1X5tayOSRrO1cBKuNNP0NpqEoTwZuV9M=";
   };
 
   build-system = [ setuptools ];
