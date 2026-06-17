From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-emulator-core: 3.6.3 -> 3.8.0
Date: Wed, 17 Jun 2026 05:24:31 +0000
Message-ID: <532536.patch.d8cde5869ef0@nixpkgs.nixlore.dev>
In-Reply-To: <532536@nixpkgs.nixlore.dev>
References: <532536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532536/commits/d8cde5869ef0ea80ba78ab1fd9c2612e129fff3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lifx-emulator-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index 7079f9770ca1..51960cb53f77 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.6.3";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-bZ+u/OKFDYV0kQLeVQPDyLKC9KCTJydbl0xnuOsrh+0=";
+    hash = "sha256-hAgneMgcq7PgOTkjsLeceqoL74FvyCPwJ57n0gZnt3g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
