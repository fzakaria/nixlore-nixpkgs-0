From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.publicsuffixlist: 1.1.0.20261018 -> 1.1.2.20261021
Date: Wed, 21 Oct 2026 06:53:01 +0000
Message-ID: <576708.patch.554fac823f7c@nixpkgs.nixlore.dev>
In-Reply-To: <576708@nixpkgs.nixlore.dev>
References: <576708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576708/commits/554fac823f7c802bc06ed99fea81054f0cc5557f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261021-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 3d825d26c08f..6ecde5bc857d 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.0.20261018";
+  version = "1.1.2.20261021";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-h4YbnZry8DXmitH9lfn/HK+SyMIYfKnPXH2HhdsPIhs=";
+    hash = "sha256-47DPBZGIHvGoPNV1Blwxfhq1b9H+MLwJoCdj37pS+oM=";
   };
 
   postPatch = ''
