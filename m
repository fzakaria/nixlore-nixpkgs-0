From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] musikcube: fix homepage
Date: Sun, 20 Sep 2026 03:08:41 +0000
Message-ID: <565116.patch.5fb4106fe7c0@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/5fb4106fe7c03e13888ec13ea83c8cfd216bd832
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musikcube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/musikcube/package.nix b/pkgs/by-name/mu/musikcube/package.nix
index 1b5b833052c3..1b2435d2eace 100644
--- a/pkgs/by-name/mu/musikcube/package.nix
+++ b/pkgs/by-name/mu/musikcube/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Terminal-based music player, library, and streaming audio server";
-    homepage = "https://musikcube.com/";
+    homepage = "https://github.com/clangen/musikcube";
     maintainers = with lib.maintainers; [
       aanderse
       afh
