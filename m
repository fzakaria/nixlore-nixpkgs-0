From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.progettihwsw: 0.1.3 -> 0.1.4
Date: Wed, 07 Oct 2026 16:29:42 +0000
Message-ID: <571402.patch.f51a46ab52f7@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f51a46ab52f755f184e59c57c537d82ada2bb624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ardaseremet/progettihwsw/compare/v0.1.3...v0.1.4
---
 pkgs/development/python-modules/progettihwsw/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/progettihwsw/default.nix b/pkgs/development/python-modules/progettihwsw/default.nix
index 965d02274742..a7d3ee988ab9 100644
--- a/pkgs/development/python-modules/progettihwsw/default.nix
+++ b/pkgs/development/python-modules/progettihwsw/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "progettihwsw";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ardaseremet";
     repo = "progettihwsw";
-    tag = version;
-    hash = "sha256-9dpZyQ7i3WNdDVyEBLz4bJcWF1Ap7SH089PXWYI6UOA=";
+    tag = "v${version}";
+    hash = "sha256-MSHb9zRfrsQ7Gh+31Ky7pH8dwOqM17tbqpBELSif60U=";
   };
 
   build-system = [ setuptools ];
