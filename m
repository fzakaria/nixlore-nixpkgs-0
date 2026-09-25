From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] toluapp: fix homepage
Date: Fri, 25 Sep 2026 22:34:00 +0000
Message-ID: <566989.patch.82e49139fa8d@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/82e49139fa8d61698369b27f0dbc4a158db5cb84
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toluapp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toluapp/package.nix b/pkgs/by-name/to/toluapp/package.nix
index 51fe973610c7..b0cebcfca424 100644
--- a/pkgs/by-name/to/toluapp/package.nix
+++ b/pkgs/by-name/to/toluapp/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Tool to integrate C/Cpp code with Lua";
-    homepage = "http://www.codenix.com/~tolua/";
+    homepage = "https://github.com/LuaDist/toluapp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ colinsane ];
     mainProgram = "tolua++";
