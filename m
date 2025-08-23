From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todoman: 4.5.0 -> 4.6.0
Date: Sat, 23 Aug 2025 17:03:19 +0000
Message-ID: <436241.patch.694d2c925442@nixpkgs.nixlore.dev>
In-Reply-To: <436241@nixpkgs.nixlore.dev>
References: <436241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436241/commits/694d2c92544202fb5dad8e2c9848b7748e44fb81
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoman/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index a45aa5b5b9e5..49c38c8b9210 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -5,18 +5,19 @@
   lib,
   python3,
   sphinxHook,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "todoman";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimutils";
     repo = "todoman";
     tag = "v${version}";
-    hash = "sha256-sk5LgFNo5Dc+oHCLu464Q1g0bk1QGsA7xMtMiits/8c=";
+    hash = "sha256-WMIXPPtW1227iDXLqG/JIYdNp5bxHxTlqpFtcIvZ8Aw=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +50,7 @@ python3.pkgs.buildPythonApplication rec {
     pytest-cov-stub
     pytestCheckHook
     pytz
+    writableTmpDirAsHomeHook
   ];
 
   outputs = [
