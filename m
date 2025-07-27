From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cramjam: 2.11.0 -> 2.11.0.post1
Date: Sun, 27 Jul 2025 21:29:45 +0000
Message-ID: <428929.patch.a8f44a235f99@nixpkgs.nixlore.dev>
In-Reply-To: <428929@nixpkgs.nixlore.dev>
References: <428929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428929/commits/a8f44a235f99eba8b2233a0ceea136cdb42860d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milesgranger/cramjam/compare/refs/tags/v2.11.0...refs/tags/v2.11.0.post1

Changelog: https://github.com/milesgranger/cramjam/releases/tag/v2.11.0.post1
---
 pkgs/development/python-modules/cramjam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 4f6443948ca1..c6bf9311cc24 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "cramjam";
-  version = "2.11.0";
+  version = "2.11.0.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milesgranger";
     repo = "cramjam";
     tag = "v${version}";
-    hash = "sha256-Ev1wiqsTRoWnURqHDRUlGCw7DlmkNUIHzJKNwHETco0=";
+    hash = "sha256-iYx/cPQpZVVPAH+HTiYH/E9tmdnHvKf3Cel4yZpXSIA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
