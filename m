From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.inkbird-ble: 1.5.2 -> 1.7.0
Date: Mon, 29 Jun 2026 07:43:01 +0000
Message-ID: <536565.patch.92c4275e8060@nixpkgs.nixlore.dev>
In-Reply-To: <536565@nixpkgs.nixlore.dev>
References: <536565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536565/commits/92c4275e8060eaca2df2084cff08ea96b065c9c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Bluetooth-Devices/inkbird-ble/blob/v1.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/inkbird-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inkbird-ble/default.nix b/pkgs/development/python-modules/inkbird-ble/default.nix
index 94b2d814951c..da1a15893b84 100644
--- a/pkgs/development/python-modules/inkbird-ble/default.nix
+++ b/pkgs/development/python-modules/inkbird-ble/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "inkbird-ble";
-  version = "1.5.2";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "inkbird-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I07HIbrYXTlaP4TSfyZmEhj1HAjus05JEiPD9UxRatc=";
+    hash = "sha256-KANJSycM2YXBbfFsbCiq+3uaW5zWif/6e6XF9dg0F5E=";
   };
 
   build-system = [ poetry-core ];
