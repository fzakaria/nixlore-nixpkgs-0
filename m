From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extract-msg: 0.56.0 -> 0.56.1
Date: Fri, 14 Aug 2026 06:56:20 +0000
Message-ID: <552554.patch.e08cca395522@nixpkgs.nixlore.dev>
In-Reply-To: <552554@nixpkgs.nixlore.dev>
References: <552554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552554/commits/e08cca3955221302860fc40ba7f43e621d209dcd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TeamMsgExtractor/msg-extractor/compare/v0.56.0...v0.56.1

Changelog: https://github.com/TeamMsgExtractor/msg-extractor/blob/v0.56.1/CHANGELOG.md
---
 pkgs/development/python-modules/extract-msg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 50c7e0a484c3..54a7edabff23 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "extract-msg";
-  version = "0.56.0";
+  version = "0.56.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
     repo = "msg-extractor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zp31WhQQMJlxg52AHsiqxyxqIy1BXpdBkyNIgg2V5aw=";
+    hash = "sha256-9d4eu7fJyQBQ3XhPK7O16YIBha2YwaP8AvYh/6A2AYo=";
   };
 
   pythonRelaxDeps = [
