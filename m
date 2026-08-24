From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.energyid-webhooks: 0.0.14 -> 0.0.15
Date: Mon, 24 Aug 2026 04:48:54 +0000
Message-ID: <555949.patch.86fd61c38013@nixpkgs.nixlore.dev>
In-Reply-To: <555949@nixpkgs.nixlore.dev>
References: <555949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555949/commits/86fd61c380137e2de22a4618c08b6b8f22f6015b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/energyid-webhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energyid-webhooks/default.nix b/pkgs/development/python-modules/energyid-webhooks/default.nix
index 0f7dc6424104..b61e202925e4 100644
--- a/pkgs/development/python-modules/energyid-webhooks/default.nix
+++ b/pkgs/development/python-modules/energyid-webhooks/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "energyid-webhooks";
-  version = "0.0.14";
+  version = "0.0.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnergieID";
     repo = "energyid-webhooks-py";
     tag = "v${version}";
-    hash = "sha256-43JfRBtRoERHYkhXjslxjohm8ypzgObRBmzbEwuzu7M=";
+    hash = "sha256-Izcib/HUNCZjeayq1F2u/+1swRmfbKiU5dut39Tcr1g=";
   };
 
   build-system = [
