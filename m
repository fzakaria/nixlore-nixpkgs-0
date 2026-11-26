From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ihcsdk: 2.8.14 -> 2.8.15
Date: Thu, 26 Nov 2026 18:51:57 +0000
Message-ID: <593766.patch.3828598b4e29@nixpkgs.nixlore.dev>
In-Reply-To: <593766@nixpkgs.nixlore.dev>
References: <593766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593766/commits/3828598b4e299589658116f4c6cc3f266f216955
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ihcsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihcsdk/default.nix b/pkgs/development/python-modules/ihcsdk/default.nix
index 21046cc6f532..8fd289357d31 100644
--- a/pkgs/development/python-modules/ihcsdk/default.nix
+++ b/pkgs/development/python-modules/ihcsdk/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ihcsdk";
-  version = "2.8.14";
+  version = "2.8.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dingusdk";
     repo = "PythonIhcSdk";
     tag = "v${version}";
-    hash = "sha256-ic44xX31J35ia7p3kP4+0JMCK7TAxMB50AXWttQpo1Y=";
+    hash = "sha256-AiQhq9M+Ve6KFf0lMyAuwqJ8y/iQ/hUoDCKrFIecmA8=";
   };
 
   build-system = [ setuptools ];
