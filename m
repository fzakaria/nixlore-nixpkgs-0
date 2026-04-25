From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libgit2-glib: enable on darwin
Date: Sat, 25 Apr 2026 01:08:57 +0000
Message-ID: <513246.patch.6dc592daed4a@nixpkgs.nixlore.dev>
In-Reply-To: <513246@nixpkgs.nixlore.dev>
References: <513246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513246/commits/6dc592daed4ac25104623b348384852fd0f6ecd1
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgit2-glib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgit2-glib/package.nix b/pkgs/by-name/li/libgit2-glib/package.nix
index 8af2905f5df5..44ef51b291b5 100644
--- a/pkgs/by-name/li/libgit2-glib/package.nix
+++ b/pkgs/by-name/li/libgit2-glib/package.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/GNOME/libgit2-glib";
     license = lib.licenses.lgpl21Plus;
     teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
