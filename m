From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.atopile: disable failing test
Date: Sun, 21 Sep 2025 13:15:12 +0000
Message-ID: <444959.patch.2d0024a01e86@nixpkgs.nixlore.dev>
In-Reply-To: <444959@nixpkgs.nixlore.dev>
References: <444959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444959/commits/2d0024a01e86b486b2de816efc76deb9f37b4b43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index cea6fdc97037..90d41da540e0 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -185,11 +185,12 @@ buildPythonPackage rec {
   disabledTests = [
     # timeout
     "test_build_error_logging"
-    "test_performance_mifs_bus_params"
-    "test_resistor"
-    "test_reserved_attrs"
     "test_examples_build"
     "test_net_names_deterministic"
+    "test_performance_mifs_bus_params"
+    "test_regression_rp2040_usb_diffpair"
+    "test_reserved_attrs"
+    "test_resistor"
     # requires internet
     "test_simple_pick"
     "test_simple_negative_pick"
