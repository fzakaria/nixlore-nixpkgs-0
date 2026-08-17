From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mango: add samiser as maintainer
Date: Mon, 17 Aug 2026 12:41:43 +0000
Message-ID: <553644.patch.825dcd40309a@nixpkgs.nixlore.dev>
In-Reply-To: <553644@nixpkgs.nixlore.dev>
References: <553644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553644/commits/825dcd40309a63d1373a3415aa66c30059b0450a
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 7bd18cd1a3ae..682c062dedc5 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       hustlerone
+      samiser
     ];
     platforms = lib.platforms.linux;
   };
