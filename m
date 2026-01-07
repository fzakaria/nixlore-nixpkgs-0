From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tuya-device-sharing-sdk: 0.2.7 -> 0.2.8
Date: Wed, 07 Jan 2026 12:44:49 +0000
Message-ID: <477729.patch.c628a0bbc1fd@nixpkgs.nixlore.dev>
In-Reply-To: <477729@nixpkgs.nixlore.dev>
References: <477729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477729/commits/c628a0bbc1fd86352f0c695b238a2753b70ddd81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tuya/tuya-device-sharing-sdk/compare/86c0510e7229b9cf41b2bae57f3557a4d83c1928...86c0510e7229b9cf41b2bae57f3557a4d83c1928
---
 .../python-modules/tuya-device-sharing-sdk/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
index be59e736e811..7c823715beb5 100644
--- a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
@@ -9,7 +9,7 @@
 }:
 let
   pname = "tuya-device-sharing-sdk";
-  version = "0.2.7";
+  version = "0.2.8";
 in
 buildPythonPackage {
   inherit pname version;
