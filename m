From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chefiq-ble: 1.0.1 -> 1.1.1
Date: Sun, 08 Nov 2026 14:43:26 +0000
Message-ID: <584963.patch.fcad6009f229@nixpkgs.nixlore.dev>
In-Reply-To: <584963@nixpkgs.nixlore.dev>
References: <584963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584963/commits/fcad6009f229def808193be5bfbd8d53df36322b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chefiq-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chefiq-ble/default.nix b/pkgs/development/python-modules/chefiq-ble/default.nix
index cd4b44ff58a6..cef5b54bb54d 100644
--- a/pkgs/development/python-modules/chefiq-ble/default.nix
+++ b/pkgs/development/python-modules/chefiq-ble/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chefiq-ble";
-  version = "1.0.1";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Invader444";
     repo = "chefiq-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aC0v3KtZEnEz90kJPxx0euUM/h6NzLnvI9WggImYQ5c=";
+    hash = "sha256-4zxEUtcsi91lgRU6WFnPMaGR5hjUWHXZyInP3MIoqEo=";
   };
 
   build-system = [ hatchling ];
