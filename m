From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprwhspr-rs: 0.3.33 -> 0.3.34
Date: Sun, 01 Nov 2026 20:19:12 +0000
Message-ID: <581916.patch.65fa2921df85@nixpkgs.nixlore.dev>
In-Reply-To: <581916@nixpkgs.nixlore.dev>
References: <581916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581916/commits/65fa2921df85fb6cbf4b63f94ea79902b629321b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprwhspr-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
index b6974a81f2ef..2f5f42fa4070 100644
--- a/pkgs/by-name/hy/hyprwhspr-rs/package.nix
+++ b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprwhspr-rs";
-  version = "0.3.33";
+  version = "0.3.34";
 
   src = fetchFromGitHub {
     owner = "better-slop";
     repo = "hyprwhspr-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-syi2ApzsWNs8+85v4yeafvc48TsWDuEvQRadAIxmOus=";
+    hash = "sha256-EYY7ojo4LBct6osLpzI1YY1Ad5RY3svX9MnPzEeHQcg=";
   };
 
-  cargoHash = "sha256-yeWUgKZ6DtBMDY6xqWXET1zzGMpXes+tTzma4A62yDs=";
+  cargoHash = "sha256-pCtPeIuFrT1aqOHjgsCOM4nEbPPPU1a+Uj0igXRSquI=";
 
   nativeBuildInputs = [
     pkg-config
