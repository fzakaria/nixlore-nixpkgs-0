From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librime-octagram: upstream relicensed to bsd3
Date: Sun, 25 Oct 2026 05:34:39 +0000
Message-ID: <578633.patch.7a5202f70a0f@nixpkgs.nixlore.dev>
In-Reply-To: <578633@nixpkgs.nixlore.dev>
References: <578633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578633/commits/7a5202f70a0f3b30564416821ef5e9a51c6f7bd5
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-octagram/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librime-octagram/package.nix b/pkgs/by-name/li/librime-octagram/package.nix
index b805126f855a..7924946481d6 100644
--- a/pkgs/by-name/li/librime-octagram/package.nix
+++ b/pkgs/by-name/li/librime-octagram/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "RIME essay grammar plugin";
     homepage = "https://github.com/lotem/librime-octagram";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ azuwis ];
   };
 }
