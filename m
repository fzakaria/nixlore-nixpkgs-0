From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.googleapis-common-protos: 1.70.0 -> 1.73.0
Date: Sun, 08 Mar 2026 16:22:03 +0000
Message-ID: <497944.patch.f4a286021561@nixpkgs.nixlore.dev>
In-Reply-To: <497944@nixpkgs.nixlore.dev>
References: <497944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497944/commits/f4a28602156170b92c8a7324fdcb518e3db8e7d8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/googleapis-common-protos-v1.70.0...googleapis-common-protos-v1.73.0

Changelog: https://github.com/googleapis/python-api-common-protos/releases/tag/googleapis-common-protos-v1.73.0
---
 .../python-modules/googleapis-common-protos/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/googleapis-common-protos/default.nix b/pkgs/development/python-modules/googleapis-common-protos/default.nix
index 5195d3472c5f..84ecd257c30b 100644
--- a/pkgs/development/python-modules/googleapis-common-protos/default.nix
+++ b/pkgs/development/python-modules/googleapis-common-protos/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "googleapis-common-protos";
-  version = "1.70.0";
+  version = "1.73.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    rev = "googleapis-common-protos-v${version}";
-    hash = "sha256-E1LISOLQcXqUMTTPLR+lwkR6gF1fuGGB44j38cIK/Z4=";
+    tag = "googleapis-common-protos-v${version}";
+    hash = "sha256-LrsmLySAOTsECwxa1NaFuyZAjar0Jbg9DHNi6uqYaxk=";
   };
 
   sourceRoot = "${src.name}/packages/googleapis-common-protos";
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   meta = {
     description = "Common protobufs used in Google APIs";
     homepage = "https://github.com/googleapis/python-api-common-protos";
-    changelog = "https://github.com/googleapis/python-api-common-protos/releases/tag/v${version}";
+    changelog = "https://github.com/googleapis/python-api-common-protos/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
