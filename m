From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.materialx: 1.39.5 -> 1.39.6
Date: Thu, 03 Dec 2026 14:50:52 +0000
Message-ID: <597076.patch.97ea372d441f@nixpkgs.nixlore.dev>
In-Reply-To: <597076@nixpkgs.nixlore.dev>
References: <597076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597076/commits/97ea372d441ff2c46e0ab9de7f89b49c98a0ab63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
index dbb9473444bc..d956aec6095b 100644
--- a/pkgs/by-name/ma/materialx/package.nix
+++ b/pkgs/by-name/ma/materialx/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "materialx";
-  version = "1.39.5";
+  version = "1.39.6";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "MaterialX";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7aY1SI5b5hVjvTtucQh6XpkwkhPZWDhsTVYLKM667/k=";
+    hash = "sha256-R8fO+6XaJGKgFkeBZ4GWO0+UOnPc1UcncT755eqfb1E=";
   };
 
   strictDeps = true;
