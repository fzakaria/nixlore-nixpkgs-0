From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bthome-ble: 3.25.0 -> 3.26.0
Date: Wed, 25 Nov 2026 11:35:38 +0000
Message-ID: <593004.patch.09cfdd7fa867@nixpkgs.nixlore.dev>
In-Reply-To: <593004@nixpkgs.nixlore.dev>
References: <593004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593004/commits/09cfdd7fa86722a8fb1941b424aad9af2b35bd6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bluetooth-devices/bthome-ble/blob/v3.26.0/CHANGELOG.md
---
 pkgs/development/python-modules/bthome-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bthome-ble/default.nix b/pkgs/development/python-modules/bthome-ble/default.nix
index 90e6154808f5..31f0cdd942d7 100644
--- a/pkgs/development/python-modules/bthome-ble/default.nix
+++ b/pkgs/development/python-modules/bthome-ble/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bthome-ble";
-  version = "3.25.0";
+  version = "3.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bthome-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sCvx3C3MQIjLJubPgrQjM+R/eTXwzwJUV2vFKXGStnw=";
+    hash = "sha256-Jp3bMB5P/5iMo+IAnJRmJCsaFfPFweB7fPc9CGICiV4=";
   };
 
   build-system = [ poetry-core ];
