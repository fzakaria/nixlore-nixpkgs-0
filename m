From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lib4vex: 0.2.0 -> 0.2.1
Date: Tue, 07 Oct 2025 21:34:58 +0000
Message-ID: <449664.patch.ed5dfcbe5651@nixpkgs.nixlore.dev>
In-Reply-To: <449664@nixpkgs.nixlore.dev>
References: <449664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449664/commits/ed5dfcbe5651f31582375872d9060f4ccd9b2d7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lib4vex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lib4vex/default.nix b/pkgs/development/python-modules/lib4vex/default.nix
index 0eaa362bff7e..5eca654f074b 100644
--- a/pkgs/development/python-modules/lib4vex/default.nix
+++ b/pkgs/development/python-modules/lib4vex/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "lib4vex";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "anthonyharrison";
     repo = "lib4vex";
     tag = "v${version}";
-    hash = "sha256-mR9ZpJDC2O04js3Kd/8qlg4Ds/jy2CmpTywRVYqmnQw=";
+    hash = "sha256-n8bWhYwKtJ4fH5VtQUfQqCNuEJj8I8S6eLkm+2SKqL8=";
   };
 
   build-system = [ setuptools ];
