From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peakrdl-regblock: 1.2.0 -> 1.3.0
Date: Tue, 24 Mar 2026 10:38:20 +0000
Message-ID: <502995.patch.6c96386f0c7d@nixpkgs.nixlore.dev>
In-Reply-To: <502995@nixpkgs.nixlore.dev>
References: <502995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502995/commits/6c96386f0c7dae9aed36948745ee099a5d87ab18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-regblock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-regblock/default.nix b/pkgs/development/python-modules/peakrdl-regblock/default.nix
index 118a967811c1..5b6f4ccaddfc 100644
--- a/pkgs/development/python-modules/peakrdl-regblock/default.nix
+++ b/pkgs/development/python-modules/peakrdl-regblock/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "peakrdl-regblock";
-  version = "1.2.0";
+  version = "1.3.0";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "SystemRDL";
     repo = "PeakRDL-regblock";
     tag = "v${version}";
-    hash = "sha256-hVHqdmXsxOoqpo84KPaK+74VPVsl61QyB5b7lFlmA0o=";
+    hash = "sha256-tIQJfz4MeRbu/TvKdAnswRft7u0xoJcoFIXAV+alUes=";
   };
 
   build-system = [
