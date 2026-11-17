From: "Ruben Hoenle" <git@hoenle.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-sbx: 0.51.0 -> 0.54.0
Date: Tue, 17 Nov 2026 20:04:35 +0000
Message-ID: <589627.patch.65bee9bc7aa6@nixpkgs.nixlore.dev>
In-Reply-To: <589627@nixpkgs.nixlore.dev>
References: <589627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589627/commits/65bee9bc7aa66016cd34f2f7ab84189cff518798
X-GitHub-Login: rubenhoenle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-sbx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index b6bf0e2af5fe..a5bcacfae467 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -15,9 +15,9 @@
 }:
 let
   hashes = {
-    "x86_64-linux" = "sha256-XWBdlN0penlhiKrUCVpKLyI2jI8nDy2sSfLt5FPU0+w=";
-    "aarch64-linux" = "sha256-QGDsoSJQPltJaB8Na6LPdANF9zK0vqsv4hk3srALpm4=";
-    "aarch64-darwin" = "sha256-GrRf0ck9MM7sb9sijadpi4se68Jc+WkCe4OkN870Ffk=";
+    "x86_64-linux" = "sha256-7e0pAXEhqFfJjUqRytWT9qngD0AQ6DBnm9OF9KXtuk0=";
+    "aarch64-linux" = "sha256-QEmDQf1rf2fY9v9LGhfHP1FoEfxhhKO9VU+bNEKpERU=";
+    "aarch64-darwin" = "sha256-6REkFdiUXC2tLLLuJp4a0un+029kZcMEa6xibIpSScQ=";
   };
   platformName = {
     "x86_64-linux" = "linux-amd64";
@@ -27,7 +27,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-sbx";
-  version = "0.51.0";
+  version = "0.54.0";
   src =
     let
       throwPlat = throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
