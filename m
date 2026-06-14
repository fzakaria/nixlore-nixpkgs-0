From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.sonos-websocket: 0.1.3 -> 0.2.0
Date: Sun, 14 Jun 2026 00:12:49 +0000
Message-ID: <531500.patch.d88c6ea64d4b@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/d88c6ea64d4bf9553dbdb6d68c41ebfe4a59524d
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jjlawren/sonos-websocket/compare/0.1.3...0.2.0

Changelog: https://github.com/jjlawren/sonos-websocket/releases/tag/0.2.0
---
 pkgs/development/python-modules/sonos-websocket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sonos-websocket/default.nix b/pkgs/development/python-modules/sonos-websocket/default.nix
index 7b265eeaf89d..3f01af05eacc 100644
--- a/pkgs/development/python-modules/sonos-websocket/default.nix
+++ b/pkgs/development/python-modules/sonos-websocket/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "sonos-websocket";
-  version = "0.1.3";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jjlawren";
     repo = "sonos-websocket";
     tag = version;
-    hash = "sha256-1sgYLwIW7VWnHJGsfIQ95AGZ5j/DPMKQr5n7F+/MsuY=";
+    hash = "sha256-Yf6osDW7+PYalj3bK7+wF2RotCVlcLJD1ulqLcxrdMU=";
   };
 
   build-system = [ setuptools ];
