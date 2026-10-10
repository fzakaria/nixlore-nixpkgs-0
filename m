From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holidays: 0.104 -> 0.106
Date: Sat, 10 Oct 2026 07:56:41 +0000
Message-ID: <572378.patch.4f07eda53925@nixpkgs.nixlore.dev>
In-Reply-To: <572378@nixpkgs.nixlore.dev>
References: <572378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572378/commits/4f07eda53925a82fec105349b8cdeb0e17ba4eea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vacanza/python-holidays/compare/v0.104...v0.106

Changelog: https://github.com/vacanza/holidays/blob/v0.106/CHANGES.md
---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index d5788c93ba13..dd17048c9c11 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holidays";
-  version = "0.104";
+  version = "0.106";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KnWs8ft4eNM+cZVfXWxlCld8J+ujivMIZikc+AqjNAk=";
+    hash = "sha256-4cPnH8Pli1LoaTGuANVYC5WzTHrMuZ+sAIupSWi+nXY=";
   };
 
   build-system = [
