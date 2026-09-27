From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-application: 3.0.11 -> 3.0.12
Date: Sun, 27 Sep 2026 07:30:38 +0000
Message-ID: <567357.patch.c985963bd55f@nixpkgs.nixlore.dev>
In-Reply-To: <567357@nixpkgs.nixlore.dev>
References: <567357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567357/commits/c985963bd55fb0daf6574001c37f4687960a713f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-application/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index c20fea16c99a..efe9a7f5ff92 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "python3-application";
-  version = "3.0.11";
+  version = "3.0.12";
   pyproject = true;
 
   disabled = !isPy3k;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "AGProjects";
     repo = "python3-application";
     rev = "release-${version}";
-    hash = "sha256-qJhs59dZUHjvLVswLIqNRBOdF+11jk73n8iRHUVcOeg=";
+    hash = "sha256-MpOEV0ce7jSNUrFrN7tISp6R86aiaRLN7pLjG04zTPc=";
   };
 
   build-system = [ setuptools ];
