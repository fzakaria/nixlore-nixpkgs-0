From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/93] code-cursor: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:52 +0000
Message-ID: <516961.patch.0bfe53a90622@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/0bfe53a90622cf8d913c924db2dd5d0b490fdd16
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 3cfeb5cbdad4..978cc595e651 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -47,7 +47,7 @@ in
   extraNativeBuildInputs = lib.optionals hostPlatform.isDarwin [ undmg ];
 
   sourceRoot =
-    if hostPlatform.isLinux then "${pname}-${version}-extracted/usr/share/cursor" else "Cursor.app";
+    if hostPlatform.isLinux then "cursor-${version}-extracted/usr/share/cursor" else "Cursor.app";
 
   tests = { };
 
