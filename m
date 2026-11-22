From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mqtt-discoverable: 0.26.3 -> 0.27.0
Date: Sun, 22 Nov 2026 11:21:32 +0000
Message-ID: <591707.patch.d18711658019@nixpkgs.nixlore.dev>
In-Reply-To: <591707@nixpkgs.nixlore.dev>
References: <591707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591707/commits/d18711658019844993604e5bc9b4eeb1d19c4e0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable/compare/v0.26.3...v0.27.0

Changelog: https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable/releases/tag/v0.27.0
---
 .../python-modules/ha-mqtt-discoverable/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
index 4eb2aae2dfe6..61cda11d3cc3 100644
--- a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
+++ b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mqtt-discoverable";
-  version = "0.26.3";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Home-Assistant-Tooling";
     repo = "ha-mqtt-discoverable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bpSLo4gANie1Dn+GSI20Ddx/zrQ1nFQsVkRwRFESCAs=";
+    hash = "sha256-Wbc0o7FjJEO3dseBZrOAWq28a10+YtZG39VL50hNNbY=";
   };
 
   pythonRelaxDeps = [
