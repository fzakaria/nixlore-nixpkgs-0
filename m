From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miniflux: 1.1.4 -> 1.1.5
Date: Thu, 22 Jan 2026 18:37:04 +0000
Message-ID: <482772.patch.92cd127816f6@nixpkgs.nixlore.dev>
In-Reply-To: <482772@nixpkgs.nixlore.dev>
References: <482772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482772/commits/92cd127816f6c8b0ed39b3c1df2cf959a991064b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniflux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
index 1a847608f7ac..b04c503ecf50 100644
--- a/pkgs/development/python-modules/miniflux/default.nix
+++ b/pkgs/development/python-modules/miniflux/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "miniflux";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "python-client";
     tag = version;
-    hash = "sha256-SCam8WiQH0cOUcqMMvhNDaNPGs7hi1RP4x4eoa5WIa4=";
+    hash = "sha256-RnND/NBTpmqT1UubGQLM7NVpIYKvue7CnRXWG0scqPo=";
   };
   build-system = [ setuptools ];
 
