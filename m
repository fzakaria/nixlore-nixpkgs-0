From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.peakrdl-regblock: 1.3.0 -> 1.3.1
Date: Thu, 02 Apr 2026 19:34:10 +0000
Message-ID: <506101.patch.d97858b50537@nixpkgs.nixlore.dev>
In-Reply-To: <506101@nixpkgs.nixlore.dev>
References: <506101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506101/commits/d97858b50537ceb64c9560f75e12a9bf2b067d0a
X-GitHub-Login: stephenjudkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-regblock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-regblock/default.nix b/pkgs/development/python-modules/peakrdl-regblock/default.nix
index 5b6f4ccaddfc..040c768fc1db 100644
--- a/pkgs/development/python-modules/peakrdl-regblock/default.nix
+++ b/pkgs/development/python-modules/peakrdl-regblock/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "peakrdl-regblock";
-  version = "1.3.0";
+  version = "1.3.1";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "SystemRDL";
     repo = "PeakRDL-regblock";
     tag = "v${version}";
-    hash = "sha256-tIQJfz4MeRbu/TvKdAnswRft7u0xoJcoFIXAV+alUes=";
+    hash = "sha256-UyDM8+hnZP5G9JqprBjVaL1kr5NyJXITaBVCfNEs2Cs=";
   };
 
   build-system = [
