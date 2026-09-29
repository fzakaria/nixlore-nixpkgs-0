From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geventhttpclient: 2.3.7 -> 2.5.1
Date: Tue, 29 Sep 2026 14:43:47 +0000
Message-ID: <568293.patch.e987188da869@nixpkgs.nixlore.dev>
In-Reply-To: <568293@nixpkgs.nixlore.dev>
References: <568293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568293/commits/e987188da8695ab08470bb33197dfbd41214868b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geventhttpclient/geventhttpclient/compare/2.3.7...2.5.0

Changelog: https://github.com/geventhttpclient/geventhttpclient/releases/tag/2.3.8
Changelog: https://github.com/geventhttpclient/geventhttpclient/releases/tag/2.3.9
Changelog: https://github.com/geventhttpclient/geventhttpclient/releases/tag/2.4.0
Changelog: https://github.com/geventhttpclient/geventhttpclient/releases/tag/2.5.0
Changelog: https://github.com/geventhttpclient/geventhttpclient/releases/tag/2.5.1
---
 pkgs/development/python-modules/geventhttpclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geventhttpclient/default.nix b/pkgs/development/python-modules/geventhttpclient/default.nix
index 0311dd10d9bb..8f42f83ef6f4 100644
--- a/pkgs/development/python-modules/geventhttpclient/default.nix
+++ b/pkgs/development/python-modules/geventhttpclient/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "geventhttpclient";
-  version = "2.3.7";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     tag = version;
     # TODO: unvendor llhttp
     fetchSubmodules = true;
-    hash = "sha256-vca2uCQ1S21xQmAXdpLhI0DFZYUSyKhSkvETa2VqbkA=";
+    hash = "sha256-qLWvw7C9TNdaUSLIiDEapBFi7MkJGsCrWsjoJZuX8Pk=";
   };
 
   build-system = [ setuptools ];
