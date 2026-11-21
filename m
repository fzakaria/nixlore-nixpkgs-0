From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gargoyle: add iedame to maintainers
Date: Sat, 21 Nov 2026 13:42:14 +0000
Message-ID: <591313.patch.a8be19e2eb4f@nixpkgs.nixlore.dev>
In-Reply-To: <591313@nixpkgs.nixlore.dev>
References: <591313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591313/commits/a8be19e2eb4f8f46618312a3c14dc0b9eb277267
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gargoyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 4d21d65e2702..0756e09357ee 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -82,6 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Interactive fiction interpreter GUI";
     mainProgram = "gargoyle";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
