From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deform: 2.0.15 -> 3.0.1
Date: Fri, 27 Feb 2026 08:49:49 +0000
Message-ID: <494641.patch.172ee029677f@nixpkgs.nixlore.dev>
In-Reply-To: <494641@nixpkgs.nixlore.dev>
References: <494641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494641/commits/172ee029677f7e8385a309364c5ba44c45992ffd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deform/default.nix b/pkgs/development/python-modules/deform/default.nix
index 16178aad42ca..a94dac39a65b 100644
--- a/pkgs/development/python-modules/deform/default.nix
+++ b/pkgs/development/python-modules/deform/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage rec {
   pname = "deform";
-  version = "2.0.15";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HpEpN2UMHbuDAHndnAOZUHYqIwIjpWd0D78bI/EJA2c=";
+    hash = "sha256-41wBUlJyXlLhlJAPilAxS9dktm49KphrRvRnbw2v5uk=";
   };
 
   build-system = [ setuptools ];
