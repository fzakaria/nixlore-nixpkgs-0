From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaidx: 0.9.2.1 -> 0.9.2.2
Date: Sun, 08 Nov 2026 23:57:19 +0000
Message-ID: <585187.patch.e02b50a58096@nixpkgs.nixlore.dev>
In-Reply-To: <585187@nixpkgs.nixlore.dev>
References: <585187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585187/commits/e02b50a58096278202a61f092b4acf7100939293
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaidx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
index 95a3c64d19fd..6bd40939e616 100644
--- a/pkgs/development/python-modules/pyfaidx/default.nix
+++ b/pkgs/development/python-modules/pyfaidx/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaidx";
-  version = "0.9.2.1";
+  version = "0.9.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdshw5";
     repo = "pyfaidx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ewlOW41XU7EwggJ7/WDFW/zptDm97zThYPcAFWOFRuA=";
+    hash = "sha256-5F49RHh8q/TvUDt+HaXdeU+FsWBcNep/lSQ7TYs/x3A=";
   };
 
   build-system = [
