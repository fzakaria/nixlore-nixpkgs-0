From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.4.0 -> 5.4.2
Date: Fri, 13 Nov 2026 04:17:01 +0000
Message-ID: <587502.patch.3f161d2953f8@nixpkgs.nixlore.dev>
In-Reply-To: <587502@nixpkgs.nixlore.dev>
References: <587502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587502/commits/3f161d2953f8fd88f18f381e82093b76eb20bc9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 830dc237b3be..ced1cb11501a 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.4.0";
+  version = "5.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4sJAOozZ3t49LXvb0f+iqolOSXsQiC+R32Fo1XSoejY=";
+    hash = "sha256-cVgere0TZsRS0wl3YR3rz7APTx6mW/znjAJHeaPXeyU=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
