From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.dbus-fast: 4.0.4 -> 5.0.14
Date: Tue, 26 May 2026 10:11:14 +0000
Message-ID: <524400.patch.b97080b2fa91@nixpkgs.nixlore.dev>
In-Reply-To: <524400@nixpkgs.nixlore.dev>
References: <524400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524400/commits/b97080b2fa91ccb191bcf277da8539df624de9ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/v4.0.4...v5.0.14

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v5.0.14
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 03772e3e51a6..c4c13c316a53 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "4.0.4";
+  version = "5.0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "dbus-fast";
     tag = "v${version}";
-    hash = "sha256-lfAG17R33YsU8HYbnM9te0H7YoVUUpB6TtqQrWbhR6Q=";
+    hash = "sha256-tRwa0GCtg+neX7Ftug9Cft91SbW/Hq34ccFEFAaMZsQ=";
   };
 
   postPatch = ''
