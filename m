From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/93] python3Packages.hassil: 3.11.0 -> 3.12.0
Date: Wed, 02 Sep 2026 20:39:43 +0000
Message-ID: <559280.patch.f5cab0129d52@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/f5cab0129d52f0eaa3d0c030bcc14c74cf54b4cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OHF-Voice/hassil/compare/v3.11.0...v3.12.0

Changelog: https://github.com/OHF-Voice/hassil/blob/v3.12.0/CHANGELOG.md
---
 pkgs/development/python-modules/hassil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hassil/default.nix b/pkgs/development/python-modules/hassil/default.nix
index 58c87e3a17df..06bf5dfcdb4d 100644
--- a/pkgs/development/python-modules/hassil/default.nix
+++ b/pkgs/development/python-modules/hassil/default.nix
@@ -16,7 +16,7 @@
 
 let
   pname = "hassil";
-  version = "3.11.0";
+  version = "3.12.0";
 in
 buildPythonPackage rec {
   inherit pname version;
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "OHF-Voice";
     repo = "hassil";
     tag = "v${version}";
-    hash = "sha256-+9ZY2K2LBf1nlZgwcV6d6dpYhm5FGJrAZ/8142sYFDg=";
+    hash = "sha256-v43znTyEx+QGTdn/9lDfBWqGzWMSzSj+Af5bRw84MZQ=";
   };
 
   build-system = [ setuptools ];
