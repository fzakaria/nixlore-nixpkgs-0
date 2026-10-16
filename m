From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ida-domain: 0.5.1 -> 0.5.1-dev.2
Date: Fri, 16 Oct 2026 19:44:22 +0000
Message-ID: <574955.patch.1292a9c6146a@nixpkgs.nixlore.dev>
In-Reply-To: <574955@nixpkgs.nixlore.dev>
References: <574955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574955/commits/1292a9c6146ae71cbcef6ccde3aecc3cb7c11516
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HexRaysSA/ida-domain/compare/v0.5.1...v0.5.1-dev.2

Changelog: https://github.com/HexRaysSA/ida-domain/releases/tag/v0.5.1-dev.2
---
 pkgs/development/python-modules/ida-domain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-domain/default.nix b/pkgs/development/python-modules/ida-domain/default.nix
index cf35a33dfb84..db4fc17b8c2d 100644
--- a/pkgs/development/python-modules/ida-domain/default.nix
+++ b/pkgs/development/python-modules/ida-domain/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-domain";
-  version = "0.5.1";
+  version = "0.5.1-dev.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HexRaysSA";
     repo = "ida-domain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vlVJnRaRNMelQ3w1SgCDvtIQJKBuULLOqKKdAvDK2y4=";
+    hash = "sha256-3kZvyrke3YYrXg7h0njnLk+vTpqc896tGi+WisYJSrk=";
   };
 
   build-system = [ hatchling ];
