From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio-filemanager: 1.0.2 -> 1.0.3
Date: Wed, 10 Jun 2026 09:58:18 +0000
Message-ID: <530291.patch.909475dfcf5a@nixpkgs.nixlore.dev>
In-Reply-To: <530291@nixpkgs.nixlore.dev>
References: <530291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530291/commits/909475dfcf5ae0bc468bc6f6033f36e2316d4cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio-filemanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portfolio-filemanager/package.nix b/pkgs/by-name/po/portfolio-filemanager/package.nix
index c95395cb5841..decc6d2ae47f 100644
--- a/pkgs/by-name/po/portfolio-filemanager/package.nix
+++ b/pkgs/by-name/po/portfolio-filemanager/package.nix
@@ -18,7 +18,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "portfolio";
-  version = "1.0.2";
+  version = "1.0.3";
 
   pyproject = false;
 
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "tchx84";
     repo = "Portfolio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-v86pQbj5+SqdzsW0Ko5TW/12NsFVNSPyX6g0e+MdzHE=";
+    hash = "sha256-KlFRgBXEoIF/UqZKSAC/oQ+OQBrl40NIXV+49jBq430=";
   };
 
   postPatch = ''
