From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bimmer-connected: mark as broken; disable failing test
Date: Wed, 21 Jan 2026 14:32:00 +0000
Message-ID: <482294.patch.4038c0b331a3@nixpkgs.nixlore.dev>
In-Reply-To: <482294@nixpkgs.nixlore.dev>
References: <482294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482294/commits/4038c0b331a3dd75d1cbc50fad54ed2ee1659102
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bimmer-connected/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bimmer-connected/default.nix b/pkgs/development/python-modules/bimmer-connected/default.nix
index 7ffc85411b0a..d6d022b9a144 100644
--- a/pkgs/development/python-modules/bimmer-connected/default.nix
+++ b/pkgs/development/python-modules/bimmer-connected/default.nix
@@ -70,6 +70,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "bimmer_connected" ];
 
   meta = {
+    broken = true; # library not working anymore due to changes at BMW side
     changelog = "https://github.com/bimmerconnected/bimmer_connected/releases/tag/${version}";
     description = "Library to read data from the BMW Connected Drive portal";
     mainProgram = "bimmerconnected";
