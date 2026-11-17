From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.pyrfc3339: 2.1.0 -> 2.1.1
Date: Tue, 17 Nov 2026 09:42:51 +0000
Message-ID: <589427.patch.d16972bfd1ea@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/d16972bfd1ea3e9313415f37696971b489388f1d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kurtraschke/pyRFC3339/blob/v2.1.1/CHANGES.rst
---
 pkgs/development/python-modules/pyrfc3339/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrfc3339/default.nix b/pkgs/development/python-modules/pyrfc3339/default.nix
index 9c732c4dbc0d..4ae122df1346 100644
--- a/pkgs/development/python-modules/pyrfc3339/default.nix
+++ b/pkgs/development/python-modules/pyrfc3339/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyrfc3339";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kurtraschke";
     repo = "pyRFC3339";
     tag = "v${version}";
-    hash = "sha256-pNtv60ecJ7kceS+dDMuKVCQGARf0SbNVBLqqTIzHDj0=";
+    hash = "sha256-LW8LA8ezhTG10nVmYl2gDawQZLzX9sUlqcF7QqGxw8c=";
   };
 
   build-system = [
