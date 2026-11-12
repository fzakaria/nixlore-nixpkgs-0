From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cwl-utils: 0.45 -> 0.47
Date: Thu, 12 Nov 2026 08:10:18 +0000
Message-ID: <587060.patch.cdac43e00dc0@nixpkgs.nixlore.dev>
In-Reply-To: <587060@nixpkgs.nixlore.dev>
References: <587060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587060/commits/cdac43e00dc08b136d155147769b4dcd7bc60cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cwl-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cwl-utils/default.nix b/pkgs/development/python-modules/cwl-utils/default.nix
index 6d434f8c0e2f..847d7606ab0b 100644
--- a/pkgs/development/python-modules/cwl-utils/default.nix
+++ b/pkgs/development/python-modules/cwl-utils/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cwl-utils";
-  version = "0.45";
+  version = "0.47";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwl-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TyPRF47G4FrMY59dXzVPfZ25qsAv24T5M2ByQjEGJp8=";
+    hash = "sha256-d62CuSsusG4tDCu2hhXAmd7tErYACPsbzcFTV77PgW0=";
   };
 
   build-system = [ hatchling ];
