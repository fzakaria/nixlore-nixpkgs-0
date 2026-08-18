From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-petname: 3.1.0 -> 3.2.0
Date: Tue, 18 Aug 2026 22:22:21 +0000
Message-ID: <554090.patch.9c876cff4b3b@nixpkgs.nixlore.dev>
In-Reply-To: <554090@nixpkgs.nixlore.dev>
References: <554090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554090/commits/9c876cff4b3b851c73e0cc8329d2334e5a6d2092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f096e0020854f52f35dca7e778a1e0e94e951c63)
---
 pkgs/by-name/ru/rust-petname/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-petname/package.nix b/pkgs/by-name/ru/rust-petname/package.nix
index 11491fa6e44c..bcd828a198f3 100644
--- a/pkgs/by-name/ru/rust-petname/package.nix
+++ b/pkgs/by-name/ru/rust-petname/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-petname";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     crateName = "petname";
-    hash = "sha256-p5sGxGYzvc1b8Ch8MBwluMVFyu2Z8IIqhJzt68o90HQ=";
+    hash = "sha256-5uPOgb89boLelqgbnLR9ojT5iouN0Znrujs69X/9mnE=";
   };
 
-  cargoHash = "sha256-7+LATYCokoh27sZkIWZ5eW4n1HZSB5fDvQKBeyObCgE=";
+  cargoHash = "sha256-Cs0vigT5dbBmqZ0DTwjnxkrQnsmqqA7cLPLYwZzlnH4=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
