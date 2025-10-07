From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reuse: 5.1.1 -> 6.1.2
Date: Tue, 07 Oct 2025 20:21:57 +0000
Message-ID: <449640.patch.b45dea68ecbe@nixpkgs.nixlore.dev>
In-Reply-To: <449640@nixpkgs.nixlore.dev>
References: <449640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449640/commits/b45dea68ecbe75c35fb3513e6850afdd6668dcae
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsfe/reuse-tool/compare/v5.1.1...v6.1.2

Changelog: https://github.com/fsfe/reuse-tool/blob/v6.1.2/CHANGELOG.md
---
 pkgs/development/python-modules/reuse/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 8cd13c3e51ab..1d1bcb8be32a 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -17,6 +17,7 @@
   python-debian,
   jinja2,
   license-expression,
+  python-magic,
   tomlkit,
 
   # test dependencies
@@ -26,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "reuse";
-  version = "5.1.1";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsfe";
     repo = "reuse-tool";
     tag = "v${version}";
-    hash = "sha256-xrYr68PpTLglTlLgTHWHJjTd62tzcOvY9h//CxYJOzM=";
+    hash = "sha256-vWBM8bvzsMAT8ONmdx3qy00SPySLsBBXPOd3sgQs/ig=";
   };
 
   outputs = [
@@ -59,6 +60,7 @@ buildPythonPackage rec {
     python-debian
     jinja2
     license-expression
+    python-magic
     tomlkit
   ];
 
