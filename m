From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] zoraxy: fix homepage
Date: Fri, 25 Sep 2026 22:33:49 +0000
Message-ID: <566989.patch.81c82ee9a7cb@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/81c82ee9a7cb917b5ae0dc2e84a70cd5204ebcc5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoraxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoraxy/package.nix b/pkgs/by-name/zo/zoraxy/package.nix
index 01162decc07f..1cbec4046dc3 100644
--- a/pkgs/by-name/zo/zoraxy/package.nix
+++ b/pkgs/by-name/zo/zoraxy/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "General purpose HTTP reverse proxy and forwarding tool written in Go";
-    homepage = "https://zoraxy.arozos.com/";
+    homepage = "https://zoraxy.aroz.org/";
     changelog = "https://github.com/tobychui/zoraxy/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.luftmensch-luftmensch ];
