From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.energyid-webhooks: 0.0.15 -> 0.0.16
Date: Thu, 03 Sep 2026 01:54:15 +0000
Message-ID: <559353.patch.36c92dfcfcc2@nixpkgs.nixlore.dev>
In-Reply-To: <559353@nixpkgs.nixlore.dev>
References: <559353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559353/commits/36c92dfcfcc20db3fe13339296bb1cce1a24c602
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/energyid-webhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energyid-webhooks/default.nix b/pkgs/development/python-modules/energyid-webhooks/default.nix
index b61e202925e4..59d856ebc64f 100644
--- a/pkgs/development/python-modules/energyid-webhooks/default.nix
+++ b/pkgs/development/python-modules/energyid-webhooks/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "energyid-webhooks";
-  version = "0.0.15";
+  version = "0.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnergieID";
     repo = "energyid-webhooks-py";
     tag = "v${version}";
-    hash = "sha256-Izcib/HUNCZjeayq1F2u/+1swRmfbKiU5dut39Tcr1g=";
+    hash = "sha256-5Oh9OLMVgAqVoGKtBYDL9BvKYEzqXySZChIDmllVaqo=";
   };
 
   build-system = [
