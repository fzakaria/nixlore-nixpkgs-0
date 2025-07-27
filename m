From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cramjam: 2.10.0 -> 2.11.0
Date: Sun, 27 Jul 2025 21:29:44 +0000
Message-ID: <428929.patch.5c2c14abfbd7@nixpkgs.nixlore.dev>
In-Reply-To: <428929@nixpkgs.nixlore.dev>
References: <428929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428929/commits/5c2c14abfbd7a016fd95902f926575a5ada43b55
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milesgranger/cramjam/compare/2.10.0...v2.11.0

Changelog: https://github.com/milesgranger/cramjam/releases/tag/v2.11.0
---
 pkgs/development/python-modules/cramjam/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 76a8825b703e..4f6443948ca1 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "cramjam";
-  version = "2.10.0";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milesgranger";
     repo = "cramjam";
-    tag = version;
-    hash = "sha256-zM3EIo7KQYWK7W3LSGaY72iYQQcRB84opLqj/lrSwwY=";
+    tag = "v${version}";
+    hash = "sha256-Ev1wiqsTRoWnURqHDRUlGCw7DlmkNUIHzJKNwHETco0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname src version;
-    hash = "sha256-eMVUDF6DWNzdNfzWuwDF0UBbJ5wQU4/DHaNkP/k2SJ8=";
+    hash = "sha256-jLGCyrVHtauWhiDghtYgt5MhgOl8wNiM7TAQhrCk2xU=";
   };
 
   nativeBuildInputs = with rustPlatform; [
