From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panache: 3.17.2 -> 3.19.0
Date: Mon, 23 Nov 2026 03:01:18 +0000
Message-ID: <591950.patch.93bb12a2d7f1@nixpkgs.nixlore.dev>
In-Reply-To: <591950@nixpkgs.nixlore.dev>
References: <591950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591950/commits/93bb12a2d7f13b8b854114518264298a7bb7b1c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
index f5e7c9bee332..0ffa0fd33fd6 100644
--- a/pkgs/by-name/pa/panache/package.nix
+++ b/pkgs/by-name/pa/panache/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "panache";
-  version = "3.17.2";
+  version = "3.19.0";
 
   src = fetchFromGitHub {
     owner = "jolars";
     repo = "panache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wa1IKmOhT2dARMGi1ScjOCC+z90u6sDwgbNk3xhk2+c=";
+    hash = "sha256-OKqoQISGY+hfLPFxfM+I3xofAwvtn7VNbkpIxNgWjC4=";
   };
 
-  cargoHash = "sha256-djEzxH+Da8LiZ3RnCrkCBaOEDepuArklMdwQMWcRvmI=";
+  cargoHash = "sha256-ZID/OfMof0s2ZV9zcjFp9qsTREttvQiFbRmt8KzFb/g=";
 
   nativeBuildInputs = [
     installShellFiles
