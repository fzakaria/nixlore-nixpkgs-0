From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ufoai: add iedame to maintainers
Date: Fri, 27 Nov 2026 22:42:05 +0000
Message-ID: <594366.patch.a1fe43a0b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <594366@nixpkgs.nixlore.dev>
References: <594366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594366/commits/a1fe43a0b7f71f16b27e430933b687010287cba8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uf/ufoai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uf/ufoai/package.nix b/pkgs/by-name/uf/ufoai/package.nix
index bbcdb481930c..1a1400de2d94 100644
--- a/pkgs/by-name/uf/ufoai/package.nix
+++ b/pkgs/by-name/uf/ufoai/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ufoai.org";
     description = "Squad-based tactical strategy game in the tradition of X-Com";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
   };
