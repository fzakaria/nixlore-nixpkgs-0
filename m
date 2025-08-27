From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.distorm3: 3.5.2 -> 3.5.2b
Date: Wed, 27 Aug 2025 07:47:31 +0000
Message-ID: <437432.patch.f6b137714aa6@nixpkgs.nixlore.dev>
In-Reply-To: <437432@nixpkgs.nixlore.dev>
References: <437432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437432/commits/f6b137714aa6996c2da8928004d1b532945eb913
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distorm3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distorm3/default.nix b/pkgs/development/python-modules/distorm3/default.nix
index c170a1c8e2b7..0ae9474e384a 100644
--- a/pkgs/development/python-modules/distorm3/default.nix
+++ b/pkgs/development/python-modules/distorm3/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "distorm3";
-  version = "3.5.2";
+  version = "3.5.2b";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "gdabah";
     repo = "distorm";
     tag = version;
-    hash = "sha256-Fhvxag2UN5wXEySP1n1pCahMQR/SfssywikeLmiASwQ=";
+    hash = "sha256-2ftEV3TMS3HT7f96k+Pwt3Mm31fVEXcHpcbbz05jycU=";
   };
 
   build-system = [
