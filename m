From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bleak-retry-connector: 4.5.0 -> 4.6.0
Date: Tue, 10 Mar 2026 14:00:14 +0000
Message-ID: <498546.patch.a61641f33924@nixpkgs.nixlore.dev>
In-Reply-To: <498546@nixpkgs.nixlore.dev>
References: <498546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498546/commits/a61641f33924f441e0aeb033f5e379f43296e92a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bleak-retry-connector/compare/v4.5.0...v4.6.0

Changelog: https://github.com/Bluetooth-Devices/bleak-retry-connector/releases/tag/v4.6.0
---
 .../python-modules/bleak-retry-connector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index a15eeaf5da4e..31841a05a876 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "bleak-retry-connector";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bleak-retry-connector";
     tag = "v${version}";
-    hash = "sha256-aGk5wNrQ8ti2qu1FxmOqPtDpivm5DRaKvwzDNz9rFmQ=";
+    hash = "sha256-wUfIP0UHL60AAq38j4Kc2enTccdhT7aaSrXWJ1y5+7I=";
   };
 
   build-system = [ poetry-core ];
