From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyvcf2: 0.34.0 -> 0.35.0
Date: Fri, 13 Nov 2026 14:37:13 +0000
Message-ID: <587710.patch.a97950482526@nixpkgs.nixlore.dev>
In-Reply-To: <587710@nixpkgs.nixlore.dev>
References: <587710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587710/commits/a9795048252643004a11fdc42845217008c7e167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyvcf2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyvcf2/default.nix b/pkgs/development/python-modules/cyvcf2/default.nix
index 4f210affdf2d..45dcc597ded4 100644
--- a/pkgs/development/python-modules/cyvcf2/default.nix
+++ b/pkgs/development/python-modules/cyvcf2/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyvcf2";
-  version = "0.34.0";
+  version = "0.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brentp";
     repo = "cyvcf2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XDo2cEcZm5y6u9Gc2e7q2tg8pt3C/5cmnWRe6Dr5x7M=";
+    hash = "sha256-ilidZhLvxFnA3qIRfifz1qCzdVgiL5zUPRJudFSPnNU=";
   };
 
   build-system = [
