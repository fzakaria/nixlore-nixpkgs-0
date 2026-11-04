From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grilo-plugins: use lua 5.5
Date: Wed, 04 Nov 2026 13:35:07 +0000
Message-ID: <583191.patch.8baca052ff1d@nixpkgs.nixlore.dev>
In-Reply-To: <583191@nixpkgs.nixlore.dev>
References: <583191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583191/commits/8baca052ff1de5dc80f0590884a32f831d9f102f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grilo-plugins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grilo-plugins/package.nix b/pkgs/by-name/gr/grilo-plugins/package.nix
index 56319422428d..497cae42c9f9 100644
--- a/pkgs/by-name/gr/grilo-plugins/package.nix
+++ b/pkgs/by-name/gr/grilo-plugins/package.nix
@@ -17,7 +17,7 @@
   librest,
   gnome,
   libxml2,
-  lua5_4,
+  lua5_5,
   liboauth,
   libmediaart,
   grilo,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     grilo
     libxml2
-    lua5_4
+    lua5_5
     liboauth
     sqlite
     gnome-online-accounts
