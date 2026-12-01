From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-generic: 1.3.0 -> 2.0.3
Date: Tue, 01 Dec 2026 02:01:23 +0000
Message-ID: <595904.patch.e5a5cdb14543@nixpkgs.nixlore.dev>
In-Reply-To: <595904@nixpkgs.nixlore.dev>
References: <595904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595904/commits/e5a5cdb14543cce9c3c514217a1735561ce661e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
index 4946a13650f9..4566a19c738c 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-generic";
-  version = "1.3.0";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "lamco-admin";
     repo = "xdg-desktop-portal-generic";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wuhsqcc/ehVQ9EYEAlRSqMFpEvyBgw+kjypkIOIkt7o=";
+    hash = "sha256-zcJunPOQ44UPsJ82IJi0nK07kZurHpazq5+OBGsd9Bw=";
   };
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
   '';
 
-  cargoHash = "sha256-XqrdzcGqS1DpAg27EqCsc5GdQ22Y9iOc7bYkDYZh+B0=";
+  cargoHash = "sha256-QK9UGErz4SZpylnWMKVMCMbbi4KWBIbwIw5TO0NcCYM=";
 
   nativeBuildInputs = [
     pkg-config
