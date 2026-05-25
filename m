From: "oliwia" <24637207+kkanden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayle: 0.3.0 -> 0.4.0
Date: Mon, 25 May 2026 13:08:40 +0000
Message-ID: <524011.patch.13f5f89256d1@nixpkgs.nixlore.dev>
In-Reply-To: <524011@nixpkgs.nixlore.dev>
References: <524011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524011/commits/13f5f89256d145c3887dfc4cdaff1d269c51ecc5
X-GitHub-Login: kkanden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index 266cd09b3ee8..3372cbbb84a8 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -21,7 +21,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayle";
-  version = "0.3.0";
+  version = "0.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wayle-rs";
     repo = "wayle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4hnbv31BWu6KbdSHphHnpl80R0ByxS0RxsM5uqtNnCU=";
+    hash = "sha256-9o4al2K3qIV4p9+ZF49nDsZQCJD9Zc//G5czUOvYS9k=";
   };
 
-  cargoHash = "sha256-sXoqNF7hzE97PkRMBnxVFNPa92CgD5gYeMd0RmzPJzY=";
+  cargoHash = "sha256-+ox31Tw65mA7nr4rkc+worXnTiGGuZkroY6OPCXaG98=";
 
   nativeBuildInputs = [
     copyDesktopItems
