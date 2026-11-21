From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshell: 4.10.9 -> 4.10.10
Date: Sat, 21 Nov 2026 06:08:22 +0000
Message-ID: <591181.patch.db0969cf4fa4@nixpkgs.nixlore.dev>
In-Reply-To: <591181@nixpkgs.nixlore.dev>
References: <591181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591181/commits/db0969cf4fa4f10c538ab5ae4bfb294ea7b4660e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
index 81302f83fda8..3dfc241d92e1 100644
--- a/pkgs/by-name/hy/hyprshell/package.nix
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprshell";
-  version = "4.10.9";
+  version = "4.10.10";
 
   src = fetchFromGitHub {
     owner = "H3rmt";
     repo = "hyprshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L7Tq0D3mndJzoEQSauEmhH2QyrxBhacOpkoR6siAAAs=";
+    hash = "sha256-46sygOoJYloveycbSld/OgJfon7UfMdrxP6L1mBymZs=";
   };
 
-  cargoHash = "sha256-RllSx/N/63Kif4hi1bD5byyu1pmLL7eAUaIpd0xLBt4=";
+  cargoHash = "sha256-dDAvi6tfz3/9CSSfHtV6ABgZezTwTB5NtM4fZnmNO/I=";
 
   nativeBuildInputs = [
     wrapGAppsHook4
