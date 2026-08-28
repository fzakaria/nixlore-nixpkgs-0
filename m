From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymitsubishi: 0.5.2 -> 0.6.0
Date: Fri, 28 Aug 2026 02:52:00 +0000
Message-ID: <557232.patch.de72ece6b4a0@nixpkgs.nixlore.dev>
In-Reply-To: <557232@nixpkgs.nixlore.dev>
References: <557232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557232/commits/de72ece6b4a0aab148c2f5dd2ae63c96d7ad92b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymitsubishi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymitsubishi/default.nix b/pkgs/development/python-modules/pymitsubishi/default.nix
index 66af76967451..8c886bd82b31 100644
--- a/pkgs/development/python-modules/pymitsubishi/default.nix
+++ b/pkgs/development/python-modules/pymitsubishi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymitsubishi";
-  version = "0.5.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymitsubishi";
     repo = "pymitsubishi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e2BbeJQH1SSge/SoU5ylF1/wHz2BBcBRqlpvX8WFJhs=";
+    hash = "sha256-2lw12ElOhx+Sdjnh1P+p+L87e8kWLlYQDr7bHqaatS4=";
   };
 
   postPatch = ''
