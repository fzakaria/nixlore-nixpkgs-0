From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polenum: 1.6.1-unstable-2024-07-30 -> 1.7
Date: Sat, 20 Sep 2025 20:36:04 +0000
Message-ID: <444766.patch.5965026fedc9@nixpkgs.nixlore.dev>
In-Reply-To: <444766@nixpkgs.nixlore.dev>
References: <444766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444766/commits/5965026fedc960966539a6ba04b87fdc89fa3997
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Wh1t3Fox/polenum/compare/6f95ce0f9936d8c20820e199a4bb1ea68d2f061f...6f95ce0f9936d8c20820e199a4bb1ea68d2f061f

Release: https://github.com/Wh1t3Fox/polenum/releases/tag/1.7
---
 pkgs/by-name/po/polenum/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/polenum/package.nix b/pkgs/by-name/po/polenum/package.nix
index a4443f02e2de..2e7cec24462a 100644
--- a/pkgs/by-name/po/polenum/package.nix
+++ b/pkgs/by-name/po/polenum/package.nix
@@ -4,16 +4,16 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication rec {
   pname = "polenum";
-  version = "1.6.1-unstable-2024-07-30";
+  version = "1.7";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Wh1t3Fox";
     repo = "polenum";
-    rev = "6f95ce0f9936d8c20820e199a4bb1ea68d2f061f";
-    hash = "sha256-aCX7dByfkUSFHjhRAjrFhbbeIgYNGixnB5pHE/lftng=";
+    tag = version;
+    hash = "sha256-/xjGwolpbkh/ig0N9gpSTQMIJ/2ayThRBzx3tF1kfjM=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
