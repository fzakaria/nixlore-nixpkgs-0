From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.typedunits: add changelog to meta
Date: Wed, 19 Aug 2026 16:09:00 +0000
Message-ID: <554353.patch.5ecc85af75c2@nixpkgs.nixlore.dev>
In-Reply-To: <554353@nixpkgs.nixlore.dev>
References: <554353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554353/commits/5ecc85af75c2d27c434c6536c316c217c89830c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typedunits/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
index 93c6220ba28c..97a9e5e92098 100644
--- a/pkgs/development/python-modules/typedunits/default.nix
+++ b/pkgs/development/python-modules/typedunits/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage rec {
   meta = {
     description = "Units and dimensions library with support for static dimensionality checking and protobuffer serialization";
     homepage = "https://github.com/quantumlib/TypedUnits";
+    changelog = "https://github.com/quantumlib/TypedUnits/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
