From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshell: 4.10.10 -> 4.10.11
Date: Fri, 11 Dec 2026 05:04:36 +0000
Message-ID: <600627.patch.4e9d0835be52@nixpkgs.nixlore.dev>
In-Reply-To: <600627@nixpkgs.nixlore.dev>
References: <600627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600627/commits/4e9d0835be5203d3d476fec7e9a3b9d9c48f5ebd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
index 3dfc241d92e1..32f0e57d7494 100644
--- a/pkgs/by-name/hy/hyprshell/package.nix
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprshell";
-  version = "4.10.10";
+  version = "4.10.11";
 
   src = fetchFromGitHub {
     owner = "H3rmt";
     repo = "hyprshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-46sygOoJYloveycbSld/OgJfon7UfMdrxP6L1mBymZs=";
+    hash = "sha256-2asfSD4QgPOx28VCRCLhh65NQ+++RDc4T9v3v6DI5oY=";
   };
 
-  cargoHash = "sha256-dDAvi6tfz3/9CSSfHtV6ABgZezTwTB5NtM4fZnmNO/I=";
+  cargoHash = "sha256-zmnZsZJSLy3mxuf9dMVP5uDxV0sFkkBCYKuumCFqtJc=";
 
   nativeBuildInputs = [
     wrapGAppsHook4
