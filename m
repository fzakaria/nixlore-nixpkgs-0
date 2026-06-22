From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] source-highlight: remove me (SuperSandro2000) from maintainers
Date: Mon, 22 Jun 2026 21:09:43 +0000
Message-ID: <534382.patch.d0733546ceed@nixpkgs.nixlore.dev>
In-Reply-To: <534382@nixpkgs.nixlore.dev>
References: <534382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534382/commits/d0733546ceed1d12d3d63312676f21b7ea4c73c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-highlight/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/so/source-highlight/package.nix b/pkgs/by-name/so/source-highlight/package.nix
index 088e577bd745..ee845c972509 100644
--- a/pkgs/by-name/so/source-highlight/package.nix
+++ b/pkgs/by-name/so/source-highlight/package.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "source-highlight";
     maintainers = with lib.maintainers; [
-      SuperSandro2000
       yiyu
     ];
     platforms = lib.platforms.all;
