From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gscreenshot: remove setuptools dependency
Date: Thu, 11 Jun 2026 09:20:19 +0000
Message-ID: <530658.patch.13db573f359b@nixpkgs.nixlore.dev>
In-Reply-To: <530658@nixpkgs.nixlore.dev>
References: <530658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530658/commits/13db573f359bed6ecff3c5a0bf3e586c30d0a3fb
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gscreenshot/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gs/gscreenshot/package.nix b/pkgs/by-name/gs/gscreenshot/package.nix
index 1246a870f7c3..e12dfc39947d 100644
--- a/pkgs/by-name/gs/gscreenshot/package.nix
+++ b/pkgs/by-name/gs/gscreenshot/package.nix
@@ -57,7 +57,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ++ (with python3Packages; [
     pillow
     pygobject3
-    setuptools
   ]);
 
   patches = [ ./0001-Changing-paths-to-be-nix-compatible.patch ];
