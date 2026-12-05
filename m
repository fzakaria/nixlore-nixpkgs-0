From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-ble: 0.9.3 -> 0.9.4
Date: Sat, 05 Dec 2026 01:18:25 +0000
Message-ID: <597748.patch.aff28548c103@nixpkgs.nixlore.dev>
In-Reply-To: <597748@nixpkgs.nixlore.dev>
References: <597748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597748/commits/aff28548c103d4a4477d1c1907bf64b5f2036ff2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/victron-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-ble/default.nix b/pkgs/development/python-modules/victron-ble/default.nix
index 021ea67a2f22..a2121b7f2c44 100644
--- a/pkgs/development/python-modules/victron-ble/default.nix
+++ b/pkgs/development/python-modules/victron-ble/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "victron-ble";
-  version = "0.9.3";
+  version = "0.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keshavdv";
     repo = "victron-ble";
     tag = "v${version}";
-    hash = "sha256-ALdNM6U9bEX/KHcQu+7vM8Z42dEdxYtuxQRZMf10DyI=";
+    hash = "sha256-qDdnOsNiJ4qAghKSq9osYb6e/u6AiqsPuMR5KdVuQJk=";
   };
 
   build-system = [ setuptools ];
