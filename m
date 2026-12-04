From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastexcel: 0.21.0 -> 0.22.0
Date: Fri, 04 Dec 2026 07:17:30 +0000
Message-ID: <597374.patch.6683ed1ff531@nixpkgs.nixlore.dev>
In-Reply-To: <597374@nixpkgs.nixlore.dev>
References: <597374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597374/commits/6683ed1ff531572ae0bb3b319992dbaadeabfa84
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ToucanToco/fastexcel/compare/v0.21.0...v0.22.0

Changelog: https://github.com/ToucanToco/fastexcel/releases/tag/v0.22.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/fastexcel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastexcel/default.nix b/pkgs/development/python-modules/fastexcel/default.nix
index 519ec6e6505b..5ff351cf37de 100644
--- a/pkgs/development/python-modules/fastexcel/default.nix
+++ b/pkgs/development/python-modules/fastexcel/default.nix
@@ -20,19 +20,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastexcel";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ToucanToco";
     repo = "fastexcel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-//zEMGJvFlujnIReA/f2YLk1xfinq9EymsfP7GdkPb8=";
+    hash = "sha256-MXr+4KJ9rhoVrborCfPjc1IG1br3xTK8BDiotKjZhts=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-SmuGW3iNZlX4Ldfv8Mqxleu7ucAFIUECBvUOuqcEcf0=";
+    hash = "sha256-IS2fJbSPrQwTz8yh4y4Vr3+4mnx4KvXBaMHxeLtvXPk=";
   };
 
   nativeBuildInputs = [
