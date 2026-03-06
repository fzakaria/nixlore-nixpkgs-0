From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 39.3.1 -> 39.4.0
Date: Fri, 06 Mar 2026 04:21:30 +0000
Message-ID: <497085.patch.adcdcdf044a1@nixpkgs.nixlore.dev>
In-Reply-To: <497085@nixpkgs.nixlore.dev>
References: <497085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497085/commits/adcdcdf044a18206450dfd0f983018064bda25aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 576bbb9cac06..12b543300182 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -40,13 +40,13 @@
 }:
 
 let
-  version = "39.3.1";
+  version = "39.4.0";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-MRMMPITyjpEvWuzbeM1wTsmuHIbDDbczbFulKmOeNcU=";
+    hash = "sha256-ZXb5oxCILy3B261eJiXaHAmtdtjB3lM0awEHYpR1x+U=";
   };
 in
 buildPythonPackage {
