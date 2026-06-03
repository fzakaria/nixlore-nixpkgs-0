From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kagglehub: 1.0.1 -> 1.0.2
Date: Wed, 03 Jun 2026 01:49:49 +0000
Message-ID: <527370.patch.760357d1cf46@nixpkgs.nixlore.dev>
In-Reply-To: <527370@nixpkgs.nixlore.dev>
References: <527370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527370/commits/760357d1cf460c51594dc9fcf53c3d7a8c89faab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kaggle/kagglehub/compare/v1.0.1...v1.0.2

Changelog: https://github.com/Kaggle/kagglehub/blob/v1.0.2/CHANGELOG.md
---
 pkgs/development/python-modules/kagglehub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kagglehub/default.nix b/pkgs/development/python-modules/kagglehub/default.nix
index d6a217d5dbea..db88d1797753 100644
--- a/pkgs/development/python-modules/kagglehub/default.nix
+++ b/pkgs/development/python-modules/kagglehub/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kagglehub";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Kaggle";
     repo = "kagglehub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HyPFGde1v++7Ef5dSLHLA2u2RfnlwM+63RAV+lulTjw=";
+    hash = "sha256-a21HFUNU7zWGb0ZpXx8MSDVpgu7Ykx6SLbLaIO6wRm8=";
   };
 
   build-system = [
