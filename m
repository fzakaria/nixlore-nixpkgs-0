From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek-todo: 2.0.28 -> 2.2.0
Date: Mon, 10 Aug 2026 06:40:09 +0000
Message-ID: <551021.patch.80f6088f1702@nixpkgs.nixlore.dev>
In-Reply-To: <551021@nixpkgs.nixlore.dev>
References: <551021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551021/commits/80f6088f1702dfc673415ac3e8002661268f0ad6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sleek-todo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
index 9d8fc8cdaa72..a23c3f8c493d 100644
--- a/pkgs/by-name/sl/sleek-todo/package.nix
+++ b/pkgs/by-name/sl/sleek-todo/package.nix
@@ -10,7 +10,7 @@
 let
 
   pname = "sleek-todo";
-  version = "2.0.28";
+  version = "2.2.0";
 
   suffixMap = {
     aarch64-darwin = "mac-arm64.dmg";
@@ -28,7 +28,7 @@ let
       {
         aarch64-darwin = "sha256-+xqn/Ffm5p4NbWmvrCp2ViG/CGtRRXcw0gE8Cs19N2Y=";
         aarch64-linux = "sha256-ujeXAJlB1sElk7bRlZ7dbTurKzD3IGRpHxsVNmUU5Ro=";
-        x86_64-linux = "sha256-VzZwONKFl/7l6HXn387UfTllrU+x14X9vK6FN3buimU=";
+        x86_64-linux = "sha256-m5Nw6IoNXrTxuJAxKtAGoEQVRAwMj/+jhDwxcG0lWV0=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
   };
