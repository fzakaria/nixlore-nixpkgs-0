From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.distorm3: 3.5.2 -> 3.5.2b
Date: Sat, 28 Feb 2026 03:42:16 +0000
Message-ID: <495074.patch.a915876305c4@nixpkgs.nixlore.dev>
In-Reply-To: <495074@nixpkgs.nixlore.dev>
References: <495074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495074/commits/a915876305c4c80cd089158c5ac0dcabdf198403
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distorm3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distorm3/default.nix b/pkgs/development/python-modules/distorm3/default.nix
index 5c3ad161d265..853fd901f95b 100644
--- a/pkgs/development/python-modules/distorm3/default.nix
+++ b/pkgs/development/python-modules/distorm3/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "distorm3";
-  version = "3.5.2";
+  version = "3.5.2b";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gdabah";
     repo = "distorm";
     tag = version;
-    hash = "sha256-Fhvxag2UN5wXEySP1n1pCahMQR/SfssywikeLmiASwQ=";
+    hash = "sha256-2ftEV3TMS3HT7f96k+Pwt3Mm31fVEXcHpcbbz05jycU=";
   };
 
   build-system = [
