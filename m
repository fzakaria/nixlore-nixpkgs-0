From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.matter-python-client: 1.6.0 -> 1.6.1
Date: Thu, 03 Dec 2026 01:25:12 +0000
Message-ID: <596878.patch.7843ca641ff7@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/7843ca641ff7d882b819df5366cfaccb6488e056
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matter-js/matterjs-server/compare/v1.6.0...v1.6.1

Changelog: https://github.com/matter-js/matterjs-server/blob/v1.6.1/CHANGELOG.md
---
 .../python-modules/matter-python-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matter-python-client/default.nix b/pkgs/development/python-modules/matter-python-client/default.nix
index b2d261a57d3a..4ecf600dd321 100644
--- a/pkgs/development/python-modules/matter-python-client/default.nix
+++ b/pkgs/development/python-modules/matter-python-client/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "matter-python-client";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bvSJLJr4LwHRH/F+NUSZ19z0JR65hb3jJ/8Nn8yP0fo=";
+    hash = "sha256-PUXWxsPzHoJryixXTUIHvKLjqZGc4lvRGyZl8c/TT5I=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python_client";
