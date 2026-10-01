From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.pytest-memray: 1.8.0 -> 1.11.0
Date: Thu, 01 Oct 2026 20:47:34 +0000
Message-ID: <569174.patch.25dd66bb7327@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174/commits/25dd66bb73275d2e50a460a5c04e01b9ba4ba405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bloomberg/pytest-memray/compare/v1.8.0...v1.11.0
---
 pkgs/development/python-modules/pytest-memray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-memray/default.nix b/pkgs/development/python-modules/pytest-memray/default.nix
index f24ffe21881a..a860b86eb0ff 100644
--- a/pkgs/development/python-modules/pytest-memray/default.nix
+++ b/pkgs/development/python-modules/pytest-memray/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-memray";
-  version = "1.8.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "pytest-memray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-73Lyy14t2Hcqo0aTlWbGMzaxJ73bKjzc4BFE/jPG99I=";
+    hash = "sha256-BDJsEtC5vdXzBFhZ31j5xY+XUDXG0IMdIo4G/TLtZck=";
   };
 
   build-system = [
