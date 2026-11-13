From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rchitect: 0.5.2 -> 0.6.0
Date: Fri, 13 Nov 2026 07:48:28 +0000
Message-ID: <587550.patch.e2add4c63169@nixpkgs.nixlore.dev>
In-Reply-To: <587550@nixpkgs.nixlore.dev>
References: <587550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587550/commits/e2add4c631697ab8fe09e30f968e05fcadc1160c
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rchitect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index fb839bf21fc3..aa64ef2000c4 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rchitect";
-  version = "0.5.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "rchitect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/p77OoEJWc7aME7itWkwZAHJW7sNEB1iAUwvbCis//U=";
+    hash = "sha256-2OpOlPo5AVpkRbVPrXeHqCm6tK3JPI+IdMULaf0O9E0=";
   };
 
   __structuredAttrs = true;
