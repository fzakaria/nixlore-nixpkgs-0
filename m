From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/52] labwc-gtktheme: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:30 +0000
Message-ID: <564645.patch.cbf581ded8d6@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/cbf581ded8d691ae8c2bffd1e11b02f688e4ae83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-gtktheme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/la/labwc-gtktheme/package.nix b/pkgs/by-name/la/labwc-gtktheme/package.nix
index caca1ad26c97..985860f2881a 100644
--- a/pkgs/by-name/la/labwc-gtktheme/package.nix
+++ b/pkgs/by-name/la/labwc-gtktheme/package.nix
@@ -33,8 +33,6 @@ python3Packages.buildPythonApplication {
     pygobject3
   ];
 
-  strictDeps = true;
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
