From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] npush: unbreak on darwin
Date: Wed, 02 Dec 2026 04:03:22 +0000
Message-ID: <596411.patch.14dbc24c3b7a@nixpkgs.nixlore.dev>
In-Reply-To: <596411@nixpkgs.nixlore.dev>
References: <596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596411/commits/14dbc24c3b7a19b10b13e0d3474397882a0aa95b
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/np/npush/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/np/npush/package.nix b/pkgs/by-name/np/npush/package.nix
index b8ef0bbe4ad9..3de571604ba7 100644
--- a/pkgs/by-name/np/npush/package.nix
+++ b/pkgs/by-name/np/npush/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://npush.sourceforge.net/";
     description = "Sokoban-like game";
     mainProgram = "npush";
