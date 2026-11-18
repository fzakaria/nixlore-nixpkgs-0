From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pueue: 4.0.4 -> 4.0.5
Date: Wed, 18 Nov 2026 21:24:19 +0000
Message-ID: <590076.patch.82faf0f7f686@nixpkgs.nixlore.dev>
In-Reply-To: <590076@nixpkgs.nixlore.dev>
References: <590076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590076/commits/82faf0f7f686d35dff7e416ffd5676025305c7b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pueue/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pueue/package.nix b/pkgs/by-name/pu/pueue/package.nix
index cdf2fcd420fb..4314c6b7a5f8 100644
--- a/pkgs/by-name/pu/pueue/package.nix
+++ b/pkgs/by-name/pu/pueue/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pueue";
-  version = "4.0.4";
+  version = "4.0.5";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Nukesor";
     repo = "pueue";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6/Q0+ME1wwHZI5MwMULzS+2iWK2R3JiTM5I+spSjd30=";
+    hash = "sha256-xK0s3MT1hrDqAtVIgwM3tQb/yWD1mbgkZ4fJ3TxyEi4=";
   };
 
-  cargoHash = "sha256-l2i57DU8NVg7DtQqOkS/DDBJpfn7NSkgI5Wik+sKhfM=";
+  cargoHash = "sha256-aKDz1PiIh3w+q70ukVKMkcbygM3cM6hVExwhSlf5lOw=";
 
   nativeBuildInputs = [
     installShellFiles
