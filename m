From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.pysmlight: 0.5.3 -> 0.6.2
Date: Thu, 03 Dec 2026 01:25:40 +0000
Message-ID: <596878.patch.8eafcec2fb6b@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/8eafcec2fb6b73e359c6c0f70cba8b0b4166f27b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/smlight-tech/pysmlight/compare/v0.5.3...v0.6.2

Changelog: https://github.com/smlight-tech/pysmlight/releases/tag/v0.6.2
---
 pkgs/development/python-modules/pysmlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmlight/default.nix b/pkgs/development/python-modules/pysmlight/default.nix
index 1700fc95e9ae..e1dddb149d9a 100644
--- a/pkgs/development/python-modules/pysmlight/default.nix
+++ b/pkgs/development/python-modules/pysmlight/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pysmlight";
-  version = "0.5.3";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smlight-tech";
     repo = "pysmlight";
     tag = "v${version}";
-    hash = "sha256-/FL1iRQAOb+4AdrRpRRkt8NsHpQt4fHfg6qO+aUUZeo=";
+    hash = "sha256-Gd11CP5wJME21Xpv8cSQyurZvY7pRtehIaPUHwloBnE=";
   };
 
   build-system = [
