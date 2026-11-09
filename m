From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mqtt-discoverable: 0.26.2 -> 0.26.3
Date: Mon, 09 Nov 2026 10:40:54 +0000
Message-ID: <585376.patch.87b1e2dcade0@nixpkgs.nixlore.dev>
In-Reply-To: <585376@nixpkgs.nixlore.dev>
References: <585376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585376/commits/87b1e2dcade019c004c439d653596653152a6f97
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable/compare/v0.26.2...v0.26.3

Changelog: https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable/releases/tag/v0.26.3
---
 .../python-modules/ha-mqtt-discoverable/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
index 6a2624960dd0..4eb2aae2dfe6 100644
--- a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
+++ b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mqtt-discoverable";
-  version = "0.26.2";
+  version = "0.26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Home-Assistant-Tooling";
     repo = "ha-mqtt-discoverable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ftlLESG+XbYCjwPbvIzHhKqmrwwo6sTJwI9EFDo0ddM=";
+    hash = "sha256-bpSLo4gANie1Dn+GSI20Ddx/zrQ1nFQsVkRwRFESCAs=";
   };
 
   pythonRelaxDeps = [
