From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyfetch: 1.99.0 -> 2.0.1
Date: Thu, 21 Aug 2025 20:50:58 +0000
Message-ID: <435660.patch.4d188630a588@nixpkgs.nixlore.dev>
In-Reply-To: <435660@nixpkgs.nixlore.dev>
References: <435660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435660/commits/4d188630a58867a602bcfc1103f128a2190b47c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 2999b9b7285c..d5491907f0de 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -7,7 +7,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "hyfetch";
-  version = "1.99.0";
+  version = "2.0.1";
   pyproject = true;
 
   outputs = [
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "hykilpikonna";
     repo = "hyfetch";
     tag = version;
-    hash = "sha256-GL1/V+LgSXJ4b28PfinScDrJhU9VDa4pVi24zWEzbAk=";
+    hash = "sha256-OaMwUTBBpFrco2Wcodb7+3ywdD5bXDebBFEoJYsgAbE=";
   };
 
   build-system = [
