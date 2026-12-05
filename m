From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpxtool: 0.40.3 -> 0.40.4
Date: Sat, 05 Dec 2026 02:35:45 +0000
Message-ID: <597767.patch.5f6affad71e9@nixpkgs.nixlore.dev>
In-Reply-To: <597767@nixpkgs.nixlore.dev>
References: <597767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597767/commits/5f6affad71e915b29abb3d9743d074d79ac24fbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpxtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpxtool/package.nix b/pkgs/by-name/vp/vpxtool/package.nix
index 99646a2a15b7..251057f879b1 100644
--- a/pkgs/by-name/vp/vpxtool/package.nix
+++ b/pkgs/by-name/vp/vpxtool/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vpxtool";
-  version = "0.40.3";
+  version = "0.40.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "francisdb";
     repo = "vpxtool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-arl3vfImt7GfeueFSpLI2xcdXqSygs3fDiWmDkm3oKE=";
+    hash = "sha256-J2Z3qDJTG9ot+/O6neHGbw9dAU2eWogl9zOy552NH+A=";
   };
 
-  cargoHash = "sha256-OxIfqeOXW2C6svfCWN/fBnzIP9N58WAK6iUQThMRx/E=";
+  cargoHash = "sha256-VEQYafjlC6P2k6ewoMu7Ypo6FTktoUbk9v6lZiFnpNQ=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
