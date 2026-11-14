From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textile: 4.0.4 -> 4.0.5
Date: Sat, 14 Nov 2026 09:05:18 +0000
Message-ID: <588031.patch.30ac0091e5e7@nixpkgs.nixlore.dev>
In-Reply-To: <588031@nixpkgs.nixlore.dev>
References: <588031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588031/commits/30ac0091e5e7dff97040a24b049977c5b26c7d49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/textile/python-textile/compare/4.0.4...4.0.5

Changelog: https://github.com/textile/python-textile/blob/4.0.5/CHANGELOG.textile
---
 pkgs/development/python-modules/textile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textile/default.nix b/pkgs/development/python-modules/textile/default.nix
index 01473cc3d147..0f26ff3870bb 100644
--- a/pkgs/development/python-modules/textile/default.nix
+++ b/pkgs/development/python-modules/textile/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textile";
-  version = "4.0.4";
+  version = "4.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "textile";
     repo = "python-textile";
     tag = finalAttrs.version;
-    hash = "sha256-fHji+TOIFVljkvlOaRp/8EnZ6KYgMu/DLpg6PmOSEbk=";
+    hash = "sha256-wbR/IGbJkoGk1E6ymEhmqR3GUMymLPExnclYOP39yts=";
   };
 
   build-system = [
