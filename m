From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.bleak-retry-connector: 4.3.0 -> 4.4.0
Date: Sun, 24 Aug 2025 07:50:15 +0000
Message-ID: <436397.patch.31f21bdd5fd4@nixpkgs.nixlore.dev>
In-Reply-To: <436397@nixpkgs.nixlore.dev>
References: <436397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436397/commits/31f21bdd5fd4a7934a9f0ff4e32a6aff44c26de1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bleak-retry-connector/compare/v4.3.0...v4.4.0

Changelog: https://github.com/bluetooth-devices/bleak-retry-connector/blob/v4.4.0/CHANGELOG.md
---
 .../python-modules/bleak-retry-connector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index 2a6ebf9bcd95..bd4a2b4d3897 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bleak-retry-connector";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bleak-retry-connector";
     tag = "v${version}";
-    hash = "sha256-NqJBxWuFr+vMOt3Yjwaey7SPII/KNc22NKAb2DLXtKM=";
+    hash = "sha256-HmsQXIVqX0aw2LE5z+TvF3A38wwbfgOscjw0xPVaicA=";
   };
 
   build-system = [ poetry-core ];
