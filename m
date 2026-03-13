From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.govee-local-api: 2.3.0 -> 2.4.0
Date: Fri, 13 Mar 2026 12:29:26 +0000
Message-ID: <499539.patch.ecd9ce91c7a2@nixpkgs.nixlore.dev>
In-Reply-To: <499539@nixpkgs.nixlore.dev>
References: <499539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499539/commits/ecd9ce91c7a2a936b815a998097ea561f3114865
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Galorhallen/govee-local-api/compare/v2.3.0...v2.4.0

Changelog: https://github.com/Galorhallen/govee-local-api/releases/tag/v2.4.0
---
 pkgs/development/python-modules/govee-local-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/govee-local-api/default.nix b/pkgs/development/python-modules/govee-local-api/default.nix
index 3e034ff28118..f2cfb35768d4 100644
--- a/pkgs/development/python-modules/govee-local-api/default.nix
+++ b/pkgs/development/python-modules/govee-local-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "govee-local-api";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Galorhallen";
     repo = "govee-local-api";
     tag = "v${version}";
-    hash = "sha256-kAzV9zchgxB2CmdWOa1vRuhRDSE0qTon9sVvmo9AeB0=";
+    hash = "sha256-BLM1lZ/2ZUpwP8/OpgcMdwjryEcmTBKYCeMm0FoCG8A=";
   };
 
   postPatch = ''
