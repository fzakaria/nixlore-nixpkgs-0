From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-util-linux: 0.0.1-unstable-2026-09-01 -> 0.0.1-unstable-2026-09-24
Date: Thu, 14 May 2026 10:21:28 +0000
Message-ID: <520065.patch.eed0c694bf27@nixpkgs.nixlore.dev>
In-Reply-To: <520065@nixpkgs.nixlore.dev>
References: <520065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520065/commits/eed0c694bf27af276094ca88bbb80e798240b721
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-util-linux/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-util-linux/package.nix b/pkgs/by-name/uu/uutils-util-linux/package.nix
index 6aeac6f27e52..1a5244a7a277 100644
--- a/pkgs/by-name/uu/uutils-util-linux/package.nix
+++ b/pkgs/by-name/uu/uutils-util-linux/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-util-linux";
-  version = "0.0.1-unstable-2026-09-01";
+  version = "0.0.1-unstable-2026-09-24";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "util-linux";
-    rev = "77b6743fb63660a6a3f9a9ad09ff1963480d0e74";
-    hash = "sha256-QO+Lr6vl3lVS7moRDUK3fM5RdVHE9pfT64VAzKSicNA=";
+    rev = "b7772f0f602eda74b2574769fe0b568b7fb6ada4";
+    hash = "sha256-8jO3uCuQZYZBhXR+DmwRVNMtgGQaaGfsrYOj8VcIsAo=";
   };
 
   postPatch = ''
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"cut"' '"${lib.getExe' coreutils "cut"}"'
   '';
 
-  cargoHash = "sha256-XdFwScItuXWqd/IBhsZcDMilv7KkUwm0JT1sM0QFmC4=";
+  cargoHash = "sha256-jbtK0VYMRlDi7DBcnjYZBNA9K1Ir/Xmhu8bxLx0YwFA=";
 
   nativeBuildInputs = [
     pkg-config
