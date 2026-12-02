From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fpattern: enable on darwin
Date: Wed, 02 Dec 2026 06:20:12 +0000
Message-ID: <596445.patch.915ff72b64c5@nixpkgs.nixlore.dev>
In-Reply-To: <596445@nixpkgs.nixlore.dev>
References: <596445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596445/commits/915ff72b64c5dc7ef569634331d7b1aa6d628cfa
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fp/fpattern/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix
index da3d51708413..cb0322eecbf8 100644
--- a/pkgs/by-name/fp/fpattern/package.nix
+++ b/pkgs/by-name/fp/fpattern/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Filename pattern matching library functions for DOS, Windows, and Unix";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.unix;
   };
 })
