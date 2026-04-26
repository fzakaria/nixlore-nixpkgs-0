From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.ua-parser-builtins: add missing meta attributes
Date: Sun, 26 Apr 2026 23:11:32 +0000
Message-ID: <513814.patch.92814621f02f@nixpkgs.nixlore.dev>
In-Reply-To: <513814@nixpkgs.nixlore.dev>
References: <513814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513814/commits/92814621f02fa92a05ae02a855f58845e4957c55
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ua-parser-builtins/default.nix      | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/ua-parser-builtins/default.nix b/pkgs/development/python-modules/ua-parser-builtins/default.nix
index 8d75882f6868..0af3d13faca7 100644
--- a/pkgs/development/python-modules/ua-parser-builtins/default.nix
+++ b/pkgs/development/python-modules/ua-parser-builtins/default.nix
@@ -24,4 +24,14 @@ buildPythonPackage rec {
     pyyaml
     versioningit
   ];
+
+  meta = {
+    inherit (ua-parser.meta)
+      description
+      homepage
+      license
+      changelog
+      ;
+    maintainers = [ ];
+  };
 }
