From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/52] yocto-cooker: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:58 +0000
Message-ID: <564645.patch.4b8b595b2c32@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/4b8b595b2c324d5bcfad86d6986fb1c21acc9d90
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yocto-cooker/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/yo/yocto-cooker/package.nix b/pkgs/by-name/yo/yocto-cooker/package.nix
index 9f077b6665f9..8a2859585927 100644
--- a/pkgs/by-name/yo/yocto-cooker/package.nix
+++ b/pkgs/by-name/yo/yocto-cooker/package.nix
@@ -27,7 +27,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   meta = {
     description = "Meta buildtool for Yocto Project based Linux embedded systems";
