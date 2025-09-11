From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python313Packages.regex: fix homepage and license
Date: Thu, 11 Sep 2025 16:38:38 +0000
Message-ID: <442086.patch.de8f26212940@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/de8f2621294054c3ac9ff7544092125fbdc6157f
X-GitHub-Login: qweered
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
