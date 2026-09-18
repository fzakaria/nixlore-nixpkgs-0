From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/52] waydroid-helper: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:55 +0000
Message-ID: <564645.patch.50247a5bc496@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/50247a5bc4967c8a21e1fba426b684c13e0567d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 4726b7f92a45..33eeb4bc76b7 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -98,8 +98,6 @@ python3Packages.buildPythonApplication {
     pywayland
   ];
 
-  strictDeps = true;
-
   dontWrapGApps = true;
 
   makeWrapperArgs = [
