From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkmm2,4: backport URL update
Date: Mon, 02 Nov 2026 19:35:37 +0000
Message-ID: <582372.patch.c212569b2bbc@nixpkgs.nixlore.dev>
In-Reply-To: <582372@nixpkgs.nixlore.dev>
References: <582372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582372/commits/c212569b2bbc611627ae19f3ca7b0110c385f476
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Change partially on master, but gtkmm2 was removed on master.
---
 pkgs/by-name/gt/gtkmm2/package.nix | 2 +-
 pkgs/by-name/gt/gtkmm4/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtkmm2/package.nix b/pkgs/by-name/gt/gtkmm2/package.nix
index 41c6b7ae2325..9a3a7d001c64 100644
--- a/pkgs/by-name/gt/gtkmm2/package.nix
+++ b/pkgs/by-name/gt/gtkmm2/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       tutorial.
     '';
 
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gtkmm.gnome.org/";
 
     license = lib.licenses.lgpl2Plus;
 
diff --git a/pkgs/by-name/gt/gtkmm4/package.nix b/pkgs/by-name/gt/gtkmm4/package.nix
index ba33d17e7c1c..f222baf838bc 100644
--- a/pkgs/by-name/gt/gtkmm4/package.nix
+++ b/pkgs/by-name/gt/gtkmm4/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       There's extensive documentation, including API reference and a
       tutorial.
     '';
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/gtkmm";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ raskin ];
     teams = [ lib.teams.gnome ];
