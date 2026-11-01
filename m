From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-emulator-core: 3.15.0 -> 3.15.2
Date: Sun, 01 Nov 2026 10:00:10 +0000
Message-ID: <581697.patch.40c28015a09c@nixpkgs.nixlore.dev>
In-Reply-To: <581697@nixpkgs.nixlore.dev>
References: <581697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581697/commits/40c28015a09ce1c313163e3d97bd9f5e06adebc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lifx-emulator-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index a9964779c6a5..d576ec56e263 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.15.0";
+  version = "3.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-hAVFssX6rTTW99C0v/C3WBOZq5xkhAq0MEGIZwwH4bk=";
+    hash = "sha256-tmBFtsfK0nwFkogvylyHSAyROp88E3MokMdUwWhBhZ4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
