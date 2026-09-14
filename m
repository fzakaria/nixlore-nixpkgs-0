From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jicofo: 1.0-1189 -> 1.0-1205
Date: Mon, 14 Sep 2026 15:13:00 +0000
Message-ID: <563251.patch.cc910a5a5984@nixpkgs.nixlore.dev>
In-Reply-To: <563251@nixpkgs.nixlore.dev>
References: <563251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563251/commits/cc910a5a59847fb817f6505042dc6f4afeb072be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jicofo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jicofo/package.nix b/pkgs/by-name/ji/jicofo/package.nix
index 5ee4ff17f99a..a807c49459ab 100644
--- a/pkgs/by-name/ji/jicofo/package.nix
+++ b/pkgs/by-name/ji/jicofo/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jicofo";
-  version = "1.0-1189";
+  version = "1.0-1205";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jicofo_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-c6YQT/okrB/PZmD7jHPte+qWpevfKqnXm4oAtTVjm7s=";
+    hash = "sha256-DDfp6j4uPs0StXsDY6QUIaVYYWqbWwcy1KvWEmEWROQ=";
   };
 
   dontBuild = true;
