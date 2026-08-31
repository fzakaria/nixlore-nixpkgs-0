From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yanic: 1.8.3 -> 1.9.0
Date: Mon, 31 Aug 2026 18:00:32 +0000
Message-ID: <558487.patch.9d8a1c5243eb@nixpkgs.nixlore.dev>
In-Reply-To: <558487@nixpkgs.nixlore.dev>
References: <558487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558487/commits/9d8a1c5243eb43a50fa51ba1df1760d23f294b42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit fc74a92f1eb3f6cbde4167f61a573ada13b4c4b4)
---
 pkgs/by-name/ya/yanic/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
index 3f8693417862..be5b1889afce 100644
--- a/pkgs/by-name/ya/yanic/package.nix
+++ b/pkgs/by-name/ya/yanic/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "yanic";
-  version = "1.8.3";
+  version = "1.9.0";
 
   src = fetchFromCodeberg {
     owner = "FreifunkBremen";
     repo = "yanic";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-6jGuqqUr9DJyPYAVBBHc5qtfJIbvjGndT2Y+RSLMzhY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zVe4Z/Gkhrj/Qa6oXAHDG1iJgJeEj8/STylyIBbpBoo=";
   };
 
   vendorHash = "sha256-TcmkPBHxpmTgXNW8gPkzMpjPGCQu/HrZqAu9jDpPEjo=";
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Tool to collect and aggregate respondd data";
     homepage = "https://freifunkbremen.codeberg.page/yanic";
-    changelog = "https://codeberg.org/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://codeberg.org/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ herbetom ];
     mainProgram = "yanic";
