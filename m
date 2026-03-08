From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garmin-grafana: 0.3.0 -> 0.5.0
Date: Sun, 08 Mar 2026 14:11:54 +0000
Message-ID: <497911.patch.870b2e6d4672@nixpkgs.nixlore.dev>
In-Reply-To: <497911@nixpkgs.nixlore.dev>
References: <497911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497911/commits/870b2e6d4672a19b794941e352dbda570b2a9510
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garmin-grafana/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
index 262c1adaf30e..376c8584fd3c 100644
--- a/pkgs/by-name/ga/garmin-grafana/package.nix
+++ b/pkgs/by-name/ga/garmin-grafana/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonPackage rec {
   pname = "garmin-grafana";
-  version = "0.3.0";
+  version = "0.5.0";
 
   pyproject = true;
 
@@ -13,7 +13,7 @@ python3Packages.buildPythonPackage rec {
     owner = "arpanghosh8453";
     repo = "garmin-grafana";
     tag = "v${version}";
-    hash = "sha256-nuVT6LK9KIs/FwUbdfI4xpKru4jfAyj1/vmk7ji43zk=";
+    hash = "sha256-NrT4erpdWwqFBUumQdd5GqpmhIayszzkPd8fUgDRwXY=";
   };
 
   build-system = with python3Packages; [
