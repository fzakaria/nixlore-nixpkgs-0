From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notus-scanner: 23.0.0 -> 23.0.1
Date: Tue, 13 Oct 2026 19:38:09 +0000
Message-ID: <573734.patch.a46ae7cdb317@nixpkgs.nixlore.dev>
In-Reply-To: <573734@nixpkgs.nixlore.dev>
References: <573734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573734/commits/a46ae7cdb317e8d81afcf79fd2d8c17692ca96ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notus-scanner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notus-scanner/default.nix b/pkgs/development/python-modules/notus-scanner/default.nix
index 2b33202f9da5..fefa1711508b 100644
--- a/pkgs/development/python-modules/notus-scanner/default.nix
+++ b/pkgs/development/python-modules/notus-scanner/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "notus-scanner";
-  version = "23.0.0";
+  version = "23.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "notus-scanner";
     tag = "v${version}";
-    hash = "sha256-OgfJyQPmkV1nRYIQZJpyptbPdf7L6amuLP9pIz0Btbk=";
+    hash = "sha256-ZrGomSGeFX07XJnlk/etcq7JVMS7OvCW8O1uUqfqm60=";
   };
 
   pythonRelaxDeps = [
