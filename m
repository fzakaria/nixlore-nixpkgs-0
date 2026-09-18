From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mapbox-earcut: 2.0.0 -> 2.1.0
Date: Fri, 18 Sep 2026 06:10:50 +0000
Message-ID: <564450.patch.18f43bc2e039@nixpkgs.nixlore.dev>
In-Reply-To: <564450@nixpkgs.nixlore.dev>
References: <564450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564450/commits/18f43bc2e0390fb2c74e301d3bfc66b840f345bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mapbox-earcut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
index 716dc5dfb6d0..3da5408de94e 100644
--- a/pkgs/development/python-modules/mapbox-earcut/default.nix
+++ b/pkgs/development/python-modules/mapbox-earcut/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "mapbox-earcut";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skogler";
     repo = "mapbox_earcut_python";
     tag = "v${version}";
-    hash = "sha256-R5YDJbfDNf6jAvG3VJQMYay6i8dw616SUs0tPgrJt6I=";
+    hash = "sha256-fHUbmCo+r9IkP7PuAgxf7bu7lUFItjgAJprc6B2rGqU=";
   };
 
   build-system = [
