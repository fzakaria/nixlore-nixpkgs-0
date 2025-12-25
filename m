From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tuya-device-sharing-sdk: 0.2.6 -> 0.2.7
Date: Thu, 25 Dec 2025 10:35:50 +0000
Message-ID: <474062.patch.4af461648c55@nixpkgs.nixlore.dev>
In-Reply-To: <474062@nixpkgs.nixlore.dev>
References: <474062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474062/commits/4af461648c550610a5192db07ce4c1c5b6578100
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tuya/tuya-device-sharing-sdk/compare/86c0510e7229b9cf41b2bae57f3557a4d83c1928...86c0510e7229b9cf41b2bae57f3557a4d83c1928
---
 .../python-modules/tuya-device-sharing-sdk/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
index 50e58af395ff..be59e736e811 100644
--- a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
@@ -9,7 +9,7 @@
 }:
 let
   pname = "tuya-device-sharing-sdk";
-  version = "0.2.6";
+  version = "0.2.7";
 in
 buildPythonPackage {
   inherit pname version;
