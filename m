From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smbclient-ng: 3.1.0 -> 3.2.0
Date: Wed, 02 Dec 2026 08:47:36 +0000
Message-ID: <596499.patch.dd67585ecf18@nixpkgs.nixlore.dev>
In-Reply-To: <596499@nixpkgs.nixlore.dev>
References: <596499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596499/commits/dd67585ecf189329143bd358a6cc746fa3c739cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p0dalirius/smbclient-ng/compare/3.1.0...3.2.0

Changelog: https://github.com/p0dalirius/smbclient-ng/releases/tag/3.2.0
---
 pkgs/by-name/sm/smbclient-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smbclient-ng/package.nix b/pkgs/by-name/sm/smbclient-ng/package.nix
index 59310a4936ea..a5fe1ec658f4 100644
--- a/pkgs/by-name/sm/smbclient-ng/package.nix
+++ b/pkgs/by-name/sm/smbclient-ng/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "smbclient-ng";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p0dalirius";
     repo = "smbclient-ng";
     tag = finalAttrs.version;
-    hash = "sha256-y/tTAyo9ouobSRFjP53rUm2Lzm5m5IfCdX7ZOpllwTE=";
+    hash = "sha256-FxAnZTde2HD7m86g6G17lEHm2lWn+T3jmZEir6ngq/c=";
   };
 
   pythonRelaxDeps = [
