From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bypass-url-parser: 0.4.4 -> 0.4.6
Date: Sun, 15 Nov 2026 02:47:30 +0000
Message-ID: <588451.patch.695f411d042b@nixpkgs.nixlore.dev>
In-Reply-To: <588451@nixpkgs.nixlore.dev>
References: <588451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588451/commits/695f411d042ba1070e95cd7d4974f351e0978de7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/laluka/bypass-url-parser/releases/tag/v0.4.6
---
 pkgs/by-name/by/bypass-url-parser/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/by/bypass-url-parser/package.nix b/pkgs/by-name/by/bypass-url-parser/package.nix
index b9452c31d523..9638205ce2b3 100644
--- a/pkgs/by-name/by/bypass-url-parser/package.nix
+++ b/pkgs/by-name/by/bypass-url-parser/package.nix
@@ -6,21 +6,22 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "bypass-url-parser";
-  version = "0.4.4";
+  version = "0.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "laluka";
     repo = "bypass-url-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h9+kM2LmfPaaM7MK6lK/ARrArwvRn6d+3BW+rNTkqzA=";
+    hash = "sha256-wQb1sokcmluWIwUn03T3NhJ4qyrcvOzg8iWwHyjQE9s=";
   };
 
   build-system = with python3.pkgs; [ pdm-backend ];
 
   dependencies = with python3.pkgs; [
+    colorama
     coloredlogs
-    docopt
+    docopt-ng
   ];
 
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
