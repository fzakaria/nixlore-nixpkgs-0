From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arnis: drop redundant AWS_LC_SYS_USE_SYSTEM
Date: Tue, 24 Nov 2026 08:03:39 +0000
Message-ID: <592468.patch.9280d7c37807@nixpkgs.nixlore.dev>
In-Reply-To: <592468@nixpkgs.nixlore.dev>
References: <592468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592468/commits/9280d7c3780704decbab28cca75d8a92f23b964d
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arnis/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
index d175564f6efc..45fe6818d56c 100644
--- a/pkgs/by-name/ar/arnis/package.nix
+++ b/pkgs/by-name/ar/arnis/package.nix
@@ -28,8 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-m8sFlnHSKCIxjriyQF97+noti/esfAU4t1xn7ukG+8g=";
 
-  env.AWS_LC_SYS_USE_SYSTEM = true;
-
   nativeBuildInputs = [
     cargo-tauri.hook
 
