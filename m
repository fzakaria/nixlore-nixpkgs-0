From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mqtt-discoverable: 0.26.1 -> 0.26.2
Date: Fri, 06 Nov 2026 08:29:43 +0000
Message-ID: <583922.patch.5c7c67466fdf@nixpkgs.nixlore.dev>
In-Reply-To: <583922@nixpkgs.nixlore.dev>
References: <583922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583922/commits/5c7c67466fdf2186d415683917688a85b25accf6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unixorn/ha-mqtt-discoverable/compare/v0.26.1...v0.26.2

Changelog: https://github.com/unixorn/ha-mqtt-discoverable/releases/tag/v0.26.2
---
 .../python-modules/ha-mqtt-discoverable/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
index e859c858b1f3..37b3efaef306 100644
--- a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
+++ b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mqtt-discoverable";
-  version = "0.26.1";
+  version = "0.26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "ha-mqtt-discoverable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mR52KsMiNk6dGoROJAQk7DgrIcKdMhpWGNVOFM48Kiw=";
+    hash = "sha256-ftlLESG+XbYCjwPbvIzHhKqmrwwo6sTJwI9EFDo0ddM=";
   };
 
   pythonRelaxDeps = [
