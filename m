From: "Sapi" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshot-qt: 3.3.0 -> 3.5.0
Date: Tue, 07 Apr 2026 03:18:07 +0000
Message-ID: <507466.patch.d03249bc8584@nixpkgs.nixlore.dev>
In-Reply-To: <507466@nixpkgs.nixlore.dev>
References: <507466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507466/commits/d03249bc858479a34ff22608fe063fa9bf014fc3
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/openshot-qt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
index d65bde5d4c85..e480f814518a 100644
--- a/pkgs/applications/video/openshot-qt/default.nix
+++ b/pkgs/applications/video/openshot-qt/default.nix
@@ -17,12 +17,12 @@
 
 let
   pname = "openshot-qt";
-  version = "3.3.0";
+  version = "3.5.0";
   src = fetchFromGitHub {
     owner = "OpenShot";
     repo = "openshot-qt";
     tag = "v${version}";
-    hash = "sha256-+QI1772ys1Czd+KSVBAdAUjLg9mUcMZs+UhkNljY7nQ=";
+    hash = "sha256-6jQUBnWiqWlLRAa/zUmfq4y+x8SZyCD3g8JGX4x6Gl8=";
   };
 in
 mkDerivationWith python3.pkgs.buildPythonApplication {
@@ -47,9 +47,9 @@ mkDerivationWith python3.pkgs.buildPythonApplication {
   propagatedBuildInputs = with python3.pkgs; [
     httplib2
     libopenshot
-    pyqtwebengine
     pyzmq
     requests
+    pyqt5
     sip
   ];
 
