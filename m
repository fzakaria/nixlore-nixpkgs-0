From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xhtml2pdf: 0.2.17 -> 0.2.29
Date: Sat, 12 Sep 2026 11:50:56 +0000
Message-ID: <562568.patch.24f3eafd440b@nixpkgs.nixlore.dev>
In-Reply-To: <562568@nixpkgs.nixlore.dev>
References: <562568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562568/commits/24f3eafd440b3583c166314098f1a375e3f5c8d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xhtml2pdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
index 9e1396fc3348..9b5c12fa6090 100644
--- a/pkgs/development/python-modules/xhtml2pdf/default.nix
+++ b/pkgs/development/python-modules/xhtml2pdf/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "xhtml2pdf";
-  version = "0.2.17";
+  version = "0.2.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xhtml2pdf";
     repo = "xhtml2pdf";
     tag = "v${version}";
-    hash = "sha256-qp0JVp5efIrI98YT0rwFAMSEW+0aIhedfYGND4V7Mto=";
+    hash = "sha256-qcBqQTc8LomvkmHdHR1k4VKWeu7C19V2eeUkBQCqRqg=";
   };
 
   build-system = [
