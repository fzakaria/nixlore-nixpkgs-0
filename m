From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dissect-btrfs: 1.9 -> 1.10
Date: Sat, 28 Feb 2026 06:06:14 +0000
Message-ID: <495104.patch.84109c53d09c@nixpkgs.nixlore.dev>
In-Reply-To: <495104@nixpkgs.nixlore.dev>
References: <495104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495104/commits/84109c53d09c3f7a2bcddf6b84d6256931690e12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-btrfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-btrfs/default.nix b/pkgs/development/python-modules/dissect-btrfs/default.nix
index 1c1ca388a5c7..0675a90cdb9e 100644
--- a/pkgs/development/python-modules/dissect-btrfs/default.nix
+++ b/pkgs/development/python-modules/dissect-btrfs/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-btrfs";
-  version = "1.9";
+  version = "1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.btrfs";
     tag = version;
-    hash = "sha256-qOyPMDZtudrvZNlyiL16gv513zuTCd2O14Q4QwHMmoc=";
+    hash = "sha256-Uwv8XYSpPE+8MaACp2KrToZnREnKHeza/SD2Cnsp/iI=";
   };
 
   nativeBuildInputs = [
