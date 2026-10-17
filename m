From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rns-proxy: 0.1.0 -> 0.2.0
Date: Sat, 17 Oct 2026 10:16:36 +0000
Message-ID: <575203.patch.71b4613e47e4@nixpkgs.nixlore.dev>
In-Reply-To: <575203@nixpkgs.nixlore.dev>
References: <575203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575203/commits/71b4613e47e48cb9c7b493677ef3c5a5bc94a171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rn/rns-proxy/package.nix b/pkgs/by-name/rn/rns-proxy/package.nix
index 2fd9c528f42b..1f7b3327fe64 100644
--- a/pkgs/by-name/rn/rns-proxy/package.nix
+++ b/pkgs/by-name/rn/rns-proxy/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rns-proxy";
-  version = "0.1.0";
+  version = "0.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mytecor";
     repo = "rns-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+nn6BjzG/SJr8plAVj3R9c459XqvbKSGSqAnNa+QGkY=";
+    hash = "sha256-uwDScvVMbFdrkb5k3n2OJTiVSzo8O/P08NLURffnE74=";
   };
 
-  cargoHash = "sha256-o+tMlsTuFR89lNwSl3+s+WOTVVReGCJc1xAAwK1zklg=";
+  cargoHash = "sha256-vokQY+V+2qwrONiQIivedXZUvMLlAqRtdwzzpYNTBG4=";
 
   nativeBuildInputs = [
     pkg-config
