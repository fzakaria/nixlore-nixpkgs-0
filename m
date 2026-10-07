From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suscan: fix license
Date: Wed, 07 Oct 2026 17:03:29 +0000
Message-ID: <571417.patch.48ced7e1eee9@nixpkgs.nixlore.dev>
In-Reply-To: <571417@nixpkgs.nixlore.dev>
References: <571417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571417/commits/48ced7e1eee90d15196753420c124fcb999a4886
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/su/suscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/suscan/package.nix b/pkgs/by-name/su/suscan/package.nix
index db9348802ec9..f52d068a9872 100644
--- a/pkgs/by-name/su/suscan/package.nix
+++ b/pkgs/by-name/su/suscan/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Channel scanner based on sigutils library";
     homepage = "https://github.com/BatchDrake/suscan";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl3Only;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       polygon
