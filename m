From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.airos: 0.2.11 -> 0.4.3
Date: Thu, 14 Aug 2025 19:36:13 +0000
Message-ID: <433760.patch.9684abcbf064@nixpkgs.nixlore.dev>
In-Reply-To: <433760@nixpkgs.nixlore.dev>
References: <433760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433760/commits/9684abcbf064695b91ffff24949e4fafe4ebcae8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoMPaTech/python-airos/compare/v0.2.11...v0.4.3

Changelog: https://github.com/CoMPaTech/python-airos/releases/tag/v0.4.3
---
 pkgs/development/python-modules/airos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airos/default.nix b/pkgs/development/python-modules/airos/default.nix
index 612cc3414af7..7d7da628214a 100644
--- a/pkgs/development/python-modules/airos/default.nix
+++ b/pkgs/development/python-modules/airos/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "airos";
-  version = "0.2.11";
+  version = "0.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "CoMPaTech";
     repo = "python-airos";
     tag = "v${version}";
-    hash = "sha256-rPgrnLMcqUDd1+WL6uwb5Umu3a844B301l+O/GEyCGA=";
+    hash = "sha256-BE5iNmSHugp4gQxCIpMjO0z9V3FQIgD2wYC1qfgOSLc=";
   };
 
   build-system = [ setuptools ];
