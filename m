From: "Bram Buijs" <b.buijs@bb-open.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: 2.7.1 -> 2.8.0
Date: Wed, 02 Dec 2026 16:10:18 +0000
Message-ID: <596691.patch.c004b5e82297@nixpkgs.nixlore.dev>
In-Reply-To: <596691@nixpkgs.nixlore.dev>
References: <596691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596691/commits/c004b5e822970376821d5458457bbff31a1e1527
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 60c5a8704d13..29e3f1f900c2 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proton-pass-cli";
-  version = "2.7.1";
+  version = "2.8.0";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "protonpass";
     repo = "pass-cli";
     tag = finalAttrs.version;
-    hash = "sha256-ZhpWbw6vM3j7s5fcYzJ7lC9vI74lcjTSWycXwvidaS0=";
+    hash = "sha256-Vb7W4OmTHWoDSxgnlRezfW3B3J/uvw3Ce+pBJt+Adus=";
   };
 
-  cargoHash = "sha256-kih+CY2l89FTaMy/HPar1FxYfi6WKTg6S+90gHH5wSI=";
+  cargoHash = "sha256-RxXg6PMwkZoDI4UMqEYWi5ITUP7L+D0gncN5360F3dM=";
 
   # pass-uniffi-bindgen generates the Python bindings via maturin; its source
   # directory is not published in the GitHub repo, so it can't be a member
