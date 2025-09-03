From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.regex: fix homepage and license
Date: Wed, 03 Sep 2025 00:15:12 +0000
Message-ID: <439748.patch.b3f1614a9779@nixpkgs.nixlore.dev>
In-Reply-To: <439748@nixpkgs.nixlore.dev>
References: <439748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439748/commits/b3f1614a9779f98fd09dbf3637c4ff8b882f6a48
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/regex/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index df4590459ed5..6f80c6add76d 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -26,8 +26,11 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Alternative regular expression module, to replace re";
-    homepage = "https://bitbucket.org/mrabarnett/mrab-regex";
-    license = licenses.psfl;
+    homepage = "https://github.com/mrabarnett/mrab-regex";
+    license = [
+      licenses.asl20
+      licenses.cnri-python
+    ];
     maintainers = [ ];
   };
 }
