From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mango: drop yvnth as maintainer
Date: Mon, 17 Aug 2026 12:41:42 +0000
Message-ID: <553644.patch.b8e8f44aecda@nixpkgs.nixlore.dev>
In-Reply-To: <553644@nixpkgs.nixlore.dev>
References: <553644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553644/commits/b8e8f44aecdaa7fd0a2658f9dd229978cc627262
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 014b2def2097..7bd18cd1a3ae 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       hustlerone
-      yvnth
     ];
     platforms = lib.platforms.linux;
   };
