From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sos: 4.11.2 -> 4.12.1
Date: Sun, 08 Nov 2026 05:19:50 +0000
Message-ID: <584834.patch.6adc1be2779f@nixpkgs.nixlore.dev>
In-Reply-To: <584834@nixpkgs.nixlore.dev>
References: <584834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584834/commits/6adc1be2779f4a6b92c8457c8ff5814f42add7c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sos/package.nix b/pkgs/by-name/so/sos/package.nix
index 27c5f8b6ef30..2a67358c07ea 100644
--- a/pkgs/by-name/so/sos/package.nix
+++ b/pkgs/by-name/so/sos/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "sos";
-  version = "4.11.2";
+  version = "4.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosreport";
     repo = "sos";
     tag = version;
-    hash = "sha256-abMH0s+ZfLAURBJrZtTmDczuS5Id3ko0lTKfvp3OJqU=";
+    hash = "sha256-wLBi+DL2Uy+CY/4M/4lBlNYp9PI71f63xcClyRobtcs=";
   };
 
   build-system = [ python3Packages.setuptools ];
