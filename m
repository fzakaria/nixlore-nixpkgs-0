From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] ferrum: update moved src.url, make meta.homepage https
Date: Thu, 18 Dec 2025 04:56:56 +0000
Message-ID: <471884.patch.db0f9187cc45@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/db0f9187cc456ce359cdb8f7da793dbe0f7cbe15
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/ferrum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/ferrum/package.nix b/pkgs/by-name/fe/ferrum/package.nix
index b3925ee086d3..6aee48872d55 100644
--- a/pkgs/by-name/fe/ferrum/package.nix
+++ b/pkgs/by-name/fe/ferrum/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/ferrum/";
+    homepage = "https://dotcolon.net/font/ferrum/";
     description = "Decorative font";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
