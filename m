From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aws-encryption-sdk: 4.0.6 -> 4.0.7
Date: Sat, 12 Sep 2026 10:01:42 +0000
Message-ID: <562543.patch.c99f1ae68a43@nixpkgs.nixlore.dev>
In-Reply-To: <562543@nixpkgs.nixlore.dev>
References: <562543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562543/commits/c99f1ae68a43cdf174ae87b517fd82b8779eb7fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aws-encryption-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-encryption-sdk/default.nix b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
index 441da9892d46..0e3d1b8b57cb 100644
--- a/pkgs/development/python-modules/aws-encryption-sdk/default.nix
+++ b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aws-encryption-sdk";
-  version = "4.0.6";
+  version = "4.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-encryption-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E3Kc0GREozdXzM5LvH1iapYl9yr17TyxauCooeJeLxo=";
+    hash = "sha256-JVvcBKHLf4jMinUl6Z52PNteSS6XeaqGqZsnvJ9aSXQ=";
   };
 
   build-system = [ setuptools ];
