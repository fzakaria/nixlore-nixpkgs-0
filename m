From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.lifx-emulator-core: 3.12.7 -> 3.15.0
Date: Fri, 06 Nov 2026 01:24:50 +0000
Message-ID: <583840.patch.97e75270a421@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/97e75270a421c1509d0119619257da9cef3c3578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lifx-emulator-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index c5ce936ecea1..a9964779c6a5 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.12.7";
+  version = "3.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-Asb/n37gU1RqinqtVvbOAu4GHZmEbkkdzg2DmyFuHLo=";
+    hash = "sha256-hAVFssX6rTTW99C0v/C3WBOZq5xkhAq0MEGIZwwH4bk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
