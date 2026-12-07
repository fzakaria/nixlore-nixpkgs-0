From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garmin-grafana: 0.5.0 -> 0.6.0
Date: Mon, 07 Dec 2026 11:54:52 +0000
Message-ID: <598732.patch.0e5f423be269@nixpkgs.nixlore.dev>
In-Reply-To: <598732@nixpkgs.nixlore.dev>
References: <598732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598732/commits/0e5f423be2698b91010033269a74251ff89e07ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garmin-grafana/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
index f838cd51c626..d5c7a52bf1bd 100644
--- a/pkgs/by-name/ga/garmin-grafana/package.nix
+++ b/pkgs/by-name/ga/garmin-grafana/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "garmin-grafana";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arpanghosh8453";
     repo = "garmin-grafana";
     tag = "v${version}";
-    hash = "sha256-NrT4erpdWwqFBUumQdd5GqpmhIayszzkPd8fUgDRwXY=";
+    hash = "sha256-AKm40ruVSlRibxzGkIEvz2FQAQ8ealw4A85TJZgXJz0=";
   };
 
   build-system = with python3Packages; [ setuptools ];
