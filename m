From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytoolconfig: 1.3.1 -> 1.4.0
Date: Tue, 01 Dec 2026 07:59:39 +0000
Message-ID: <596001.patch.14bd1a8608e1@nixpkgs.nixlore.dev>
In-Reply-To: <596001@nixpkgs.nixlore.dev>
References: <596001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596001/commits/14bd1a8608e151697dcc8c3e7d41d4f53a8dd2b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bagel897/pytoolconfig/compare/v1.3.1...v1.4.0

Changelog: https://github.com/bagel897/pytoolconfig/releases/tag/v1.4.0
---
 pkgs/development/python-modules/pytoolconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytoolconfig/default.nix b/pkgs/development/python-modules/pytoolconfig/default.nix
index 687c05a30b15..3830d4f848ea 100644
--- a/pkgs/development/python-modules/pytoolconfig/default.nix
+++ b/pkgs/development/python-modules/pytoolconfig/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pytoolconfig";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bagel897";
     repo = "pytoolconfig";
     tag = "v${version}";
-    hash = "sha256-h21SDgVsnCDZQf5GS7sFE19L/p+OlAFZGEYKc0RHn30=";
+    hash = "sha256-n1eajQQNCAQ8BJuDw4TzSGNjgT3YVTVw5HkyZsB0GlU=";
   };
 
   outputs = [
