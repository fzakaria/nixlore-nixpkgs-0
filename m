From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cxxheaderparser: 1.7.0 -> 1.7.1
Date: Thu, 21 May 2026 07:35:13 +0000
Message-ID: <522511.patch.e7f3dea199a1@nixpkgs.nixlore.dev>
In-Reply-To: <522511@nixpkgs.nixlore.dev>
References: <522511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522511/commits/e7f3dea199a1c8394590f497e4e763c2563e4d50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robotpy/cxxheaderparser/compare/1.7.0...1.7.1

Changelog: https://github.com/robotpy/cxxheaderparser/releases/tag/1.7.1
---
 pkgs/development/python-modules/cxxheaderparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cxxheaderparser/default.nix b/pkgs/development/python-modules/cxxheaderparser/default.nix
index 00bb14afb027..8ab6bd21afda 100644
--- a/pkgs/development/python-modules/cxxheaderparser/default.nix
+++ b/pkgs/development/python-modules/cxxheaderparser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "cxxheaderparser";
-  version = "1.7.0";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robotpy";
     repo = "cxxheaderparser";
     tag = version;
-    hash = "sha256-Go5oIYwB2DONPbgajQuXfgpUCiGZvgcTZuFJ5z5qC3U=";
+    hash = "sha256-Bk/HMtIxf4YKYV78Sh3Y1+R7+gHXm9+0qHZ2Rd/kyqE=";
   };
 
   postPatch = ''
