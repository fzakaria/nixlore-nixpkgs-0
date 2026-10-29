From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.jsonschema: remove pip dependency
Date: Thu, 29 Oct 2026 13:34:56 +0000
Message-ID: <580509.patch.186602015d22@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509/commits/186602015d22468af10d526be766c682891c11c6
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds well without
---
 pkgs/development/python-modules/jsonschema/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index aae7dacff91e..a060c4c91620 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -8,7 +8,6 @@
   hatchling,
   jsonpath-ng,
   jsonschema-specifications,
-  pip,
   pytestCheckHook,
   referencing,
   rpds-py,
@@ -79,7 +78,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pip
     pytestCheckHook
   ];
 
