From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.http-message-signatures: 3.0.0 -> 3.1.0
Date: Thu, 03 Dec 2026 17:30:45 +0000
Message-ID: <597128.patch.2d2f354899ab@nixpkgs.nixlore.dev>
In-Reply-To: <597128@nixpkgs.nixlore.dev>
References: <597128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597128/commits/2d2f354899ab45fde662908285546add95ddb2da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyauth/http-message-signatures/compare/v3.0.0...v3.1.0

Changelog: https://github.com/pyauth/http-message-signatures/releases/tag/v3.1.0
---
 .../python-modules/http-message-signatures/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
index dc21b6997ebb..8b4c613a7955 100644
--- a/pkgs/development/python-modules/http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/http-message-signatures/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "http-message-signatures";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "http-message-signatures";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3ADx7xaAVBStvFHFqffrIKO5SrgIROMs+yFt03IcP+A=";
+    hash = "sha256-aJzMrhOnyL8pzY2+wjk3UCIb/5qWijUeb6rbrCh4gQo=";
   };
 
   build-system = [
