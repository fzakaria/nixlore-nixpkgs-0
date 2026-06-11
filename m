From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gscreenshot: doCheck
Date: Thu, 11 Jun 2026 09:20:18 +0000
Message-ID: <530658.patch.512b81bf8e0c@nixpkgs.nixlore.dev>
In-Reply-To: <530658@nixpkgs.nixlore.dev>
References: <530658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530658/commits/512b81bf8e0c81ec2cf5901ed71509ae41771704
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gscreenshot/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gs/gscreenshot/package.nix b/pkgs/by-name/gs/gscreenshot/package.nix
index 54bf7a92b22d..1246a870f7c3 100644
--- a/pkgs/by-name/gs/gscreenshot/package.nix
+++ b/pkgs/by-name/gs/gscreenshot/package.nix
@@ -33,8 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # needed for wrapGAppsHook3 to function
   strictDeps = false;
-  # tests require a display and fail
-  doCheck = false;
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
   dependencies = [
