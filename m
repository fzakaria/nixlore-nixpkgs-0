From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optax: 0.2.5 -> 0.2.6
Date: Mon, 15 Sep 2025 22:41:15 +0000
Message-ID: <443279.patch.8795f77e6d33@nixpkgs.nixlore.dev>
In-Reply-To: <443279@nixpkgs.nixlore.dev>
References: <443279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443279/commits/8795f77e6d33c89f0bd62785509990697d77c4cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/optax/compare/v0.2.5...v0.2.6

Changelog: https://github.com/deepmind/optax/releases/tag/v0.2.6
---
 pkgs/development/python-modules/optax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index 760962ed9be2..3284c81b9214 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "optax";
-  version = "0.2.5";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "optax";
     tag = "v${version}";
-    hash = "sha256-EGQeRYSxHdENqB3QPZFsjqwh4LYT5CF8E1K3fKFedPg=";
+    hash = "sha256-+9Q/Amb60m65ZiJsmH93e6tQmpJlMyzVUL0A7q3mS8Y=";
   };
 
   outputs = [
