From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] garage-webui: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:13 +0000
Message-ID: <498095.patch.6b409175daa6@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/6b409175daa65fc64328d552f0c280f01b7c5c7b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garage-webui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/garage-webui/package.nix b/pkgs/by-name/ga/garage-webui/package.nix
index a0d4b336b0ec..46cf29c4032a 100644
--- a/pkgs/by-name/ga/garage-webui/package.nix
+++ b/pkgs/by-name/ga/garage-webui/package.nix
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
   };
 
   frontend = stdenv.mkDerivation (finalAttrs': {
-    pname = "${finalAttrs.pname}-frontend";
+    pname = "garage-webui-frontend";
     inherit (finalAttrs) version src;
 
     nativeBuildInputs = [
