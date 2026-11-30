From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumdl: 0.3.5 -> 0.3.10
Date: Mon, 30 Nov 2026 04:17:26 +0000
Message-ID: <595369.patch.358b6294527f@nixpkgs.nixlore.dev>
In-Reply-To: <595369@nixpkgs.nixlore.dev>
References: <595369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595369/commits/358b6294527f288380e2b75b864288adebb80e53
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index e602a37c4a2b..b80e06e5c8ed 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.3.5";
+  version = "0.3.10";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9WBThxAZi6wgiaFn1DLqyEsm+majY94vgepObrzgApg=";
+    hash = "sha256-wRG1K+nrlGoDhNO2jxKZyBmaBuF6KLyHiyAkdSlyEpU=";
   };
 
-  cargoHash = "sha256-PFNjs6jAnVjbJo97CA42OKBVxVAL/r1tK+jF+pcOtcw=";
+  cargoHash = "sha256-huLWBltrsjKfxYjPFqA+QWSnMlAQ+uXPKk7nL4Nmrp8=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
