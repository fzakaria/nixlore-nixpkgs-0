From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clementine: drop unused pcre dependency
Date: Sat, 30 May 2026 12:47:52 +0000
Message-ID: <525948.patch.d1cd13b661c5@nixpkgs.nixlore.dev>
In-Reply-To: <525948@nixpkgs.nixlore.dev>
References: <525948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525948/commits/d1cd13b661c558c9695b9b15dda12bd142ff87cb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clementine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index 0b93d566a882..672eb96a2b53 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -20,7 +20,6 @@
   libpulseaudio,
   gvfs,
   libcdio,
-  pcre,
   projectm_3,
   protobuf,
   pkg-config,
@@ -83,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     gvfs
     libsForQt5.liblastfm
     libpulseaudio
-    pcre
     projectm_3
     protobuf
     libsForQt5.qca-qt5
