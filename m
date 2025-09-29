From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] orthorobot: specify license more accurately
Date: Mon, 29 Sep 2025 16:45:16 +0000
Message-ID: <447230.patch.8a05f47ac3c8@nixpkgs.nixlore.dev>
In-Reply-To: <447230@nixpkgs.nixlore.dev>
References: <447230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447230/commits/8a05f47ac3c83ba8063a5c548b8069df9d66fb48
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/or/orthorobot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index f0ebe6b1463c..b2cb33ddff43 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "orthorobot";
     maintainers = with lib.maintainers; [ leenaars ];
     platforms = lib.platforms.linux;
-    license = lib.licenses.free;
+    license = lib.licenses.wtfpl;
     downloadPage = "https://stabyourself.net/orthorobot/";
   };
 })
