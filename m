From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flye: 2.9.6 -> 2.9.7
Date: Thu, 19 Nov 2026 04:59:19 +0000
Message-ID: <590223.patch.ce07e3a26c40@nixpkgs.nixlore.dev>
In-Reply-To: <590223@nixpkgs.nixlore.dev>
References: <590223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590223/commits/ce07e3a26c404e8316cdc8a491e034d799881cf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flye/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
index facbf31db95f..74f719debbe9 100644
--- a/pkgs/by-name/fl/flye/package.nix
+++ b/pkgs/by-name/fl/flye/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flye";
-  version = "2.9.6";
+  version = "2.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikolmogorov";
     repo = "flye";
     tag = finalAttrs.version;
-    hash = "sha256-ZdrAxPKY3+HJ388tGCdpDcvW70mJ5wd4uOUkuufyqK8=";
+    hash = "sha256-ESxJdFGxLLKP/A/E3ve7rgFADeDmSldhZsm99cpR58k=";
   };
 
   patches = [
