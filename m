From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: 1.3.1 -> 1.4.0
Date: Mon, 30 Nov 2026 19:53:10 +0000
Message-ID: <595761.patch.599699f3ef03@nixpkgs.nixlore.dev>
In-Reply-To: <595761@nixpkgs.nixlore.dev>
References: <595761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595761/commits/599699f3ef036a3bddff98b1b2257ff1ee0f7c74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/a2aproject/a2a-python/compare/v1.3.1...v1.4.0

Changelog: https://github.com/a2aproject/a2a-python/blob/v1.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/a2a-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index 3409cd316f35..6349ad7c99b1 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "a2a-sdk";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "a2aproject";
     repo = "a2a-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MoLhWZrtAB4tJypxliPCC6AWgdE6doMRk2SckFI4kWo=";
+    hash = "sha256-iNjUbnjLPORoXTg/PwrjyC5oNrdrDU0AB0+u2jkY2dI=";
   };
 
   build-system = [
