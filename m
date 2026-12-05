From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tecnoballz: add iedame to maintainers
Date: Sat, 05 Dec 2026 10:47:42 +0000
Message-ID: <597884.patch.5ae9b429b644@nixpkgs.nixlore.dev>
In-Reply-To: <597884@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884/commits/5ae9b429b644aa21c9f20e155ffebcf88dd588dc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tecnoballz/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tecnoballz/package.nix b/pkgs/by-name/te/tecnoballz/package.nix
index dc2b4d1dc3cc..65d6476b4e34 100644
--- a/pkgs/by-name/te/tecnoballz/package.nix
+++ b/pkgs/by-name/te/tecnoballz/package.nix
@@ -131,7 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
       game. This game was ported from the Commodore Amiga.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      iedame
+    ];
     platforms = lib.platforms.all;
   };
 })
