From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osxphotos: 0.76.1 -> 0.77.0
Date: Tue, 22 Sep 2026 16:27:29 +0000
Message-ID: <565916.patch.e8784f782d47@nixpkgs.nixlore.dev>
In-Reply-To: <565916@nixpkgs.nixlore.dev>
References: <565916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565916/commits/e8784f782d470ed7072aa1d20048242ff1026086
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osxphotos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 6f700a44e9f4..69102427f698 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "osxphotos";
-  version = "0.76.1";
+  version = "0.77.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "osxphotos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZpY9T4Y0ZQmBgbFM0S/AuVw9YOpuM6V6CUW5GUHTjXI=";
+    hash = "sha256-nXEHOxfaDSZzaCH0jphaGmgnuFjthe9DqyFx37AQIHE=";
   };
 
   pythonRelaxDeps = [
