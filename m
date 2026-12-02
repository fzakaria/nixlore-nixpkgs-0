From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fpattern: add iedame to maintainers
Date: Wed, 02 Dec 2026 06:20:15 +0000
Message-ID: <596445.patch.46b11d9a3adb@nixpkgs.nixlore.dev>
In-Reply-To: <596445@nixpkgs.nixlore.dev>
References: <596445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596445/commits/46b11d9a3adb25ef8e96d6090ecfc47c23cd5781
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fp/fpattern/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix
index cb0322eecbf8..0970a9e69460 100644
--- a/pkgs/by-name/fp/fpattern/package.nix
+++ b/pkgs/by-name/fp/fpattern/package.nix
@@ -26,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Loadmaster/fpattern";
     description = "Filename pattern matching library functions for DOS, Windows, and Unix";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hughobrien ];
+    maintainers = with lib.maintainers; [
+      hughobrien
+      iedame
+    ];
     platforms = lib.platforms.unix;
   };
 })
