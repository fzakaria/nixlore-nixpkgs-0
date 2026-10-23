From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afsapi: 1.0.2 -> 1.0.3
Date: Fri, 23 Oct 2026 16:08:40 +0000
Message-ID: <577930.patch.e80beab1cfdf@nixpkgs.nixlore.dev>
In-Reply-To: <577930@nixpkgs.nixlore.dev>
References: <577930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577930/commits/e80beab1cfdf79fd74a04f4a1bee45f504992ab3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wlcrs/python-afsapi/compare/1.0.2...1.0.3

Changelog: https://github.com/wlcrs/python-afsapi/releases/tag/1.0.3
---
 pkgs/development/python-modules/afsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/afsapi/default.nix b/pkgs/development/python-modules/afsapi/default.nix
index 5f5b80b2bc2a..edfbc7272946 100644
--- a/pkgs/development/python-modules/afsapi/default.nix
+++ b/pkgs/development/python-modules/afsapi/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "afsapi";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wlcrs";
     repo = "python-afsapi";
     tag = finalAttrs.version;
-    hash = "sha256-ZfP8LboBDrxXULtocOTZJ0Ku/zgear4NW5ckcHUKXc4=";
+    hash = "sha256-zqwP3nzUPMcuHLLWzsZeuS203JXmzL/8B6RMU/c6Cm4=";
   };
 
   build-system = [
