From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.08.29 -> 2026.09.11
Date: Sat, 12 Sep 2026 07:58:29 +0000
Message-ID: <562515.patch.b64597f76376@nixpkgs.nixlore.dev>
In-Reply-To: <562515@nixpkgs.nixlore.dev>
References: <562515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562515/commits/b64597f76376b848c8e3042164396012b9275c83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.08.29...2026.09.11

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.09.11
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index f7c6d5caf878..806064501eeb 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.08.29";
+  version = "2026.09.11";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-v5oCEVYjd/yruYrYTDhQ4i90BB3KhpvAxCXyZWtQ/yI=";
+    hash = "sha256-ghYKRgsPJDFgpDpAfoiHV6t1Wj0FSF00YXX8pQfOSpM=";
   };
 
   build-system = [ hatchling ];
