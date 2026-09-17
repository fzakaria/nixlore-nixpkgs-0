From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-emulator-core: 3.8.0 -> 3.10.0
Date: Thu, 17 Sep 2026 21:01:22 +0000
Message-ID: <564342.patch.bec16e286142@nixpkgs.nixlore.dev>
In-Reply-To: <564342@nixpkgs.nixlore.dev>
References: <564342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564342/commits/bec16e2861427fed5abab7d9c47844569833f4e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lifx-emulator-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index 51960cb53f77..34be27f79bbe 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.8.0";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-hAgneMgcq7PgOTkjsLeceqoL74FvyCPwJ57n0gZnt3g=";
+    hash = "sha256-oP6YEiG2mYL5VuEuTZriTJlY8i1azYPylUpC/ElztlA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
