From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-cli: remove unnecessary xcbuild
Date: Tue, 24 Mar 2026 09:30:25 +0000
Message-ID: <502979.patch.dd08a056719a@nixpkgs.nixlore.dev>
In-Reply-To: <502979@nixpkgs.nixlore.dev>
References: <502979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502979/commits/dd08a056719a5ab961ab88a780704879f14ed51e
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-cli/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
index 8722e160fb1e..b735c7f102b0 100644
--- a/pkgs/by-name/jo/joplin-cli/package.nix
+++ b/pkgs/by-name/jo/joplin-cli/package.nix
@@ -8,7 +8,6 @@
   pkg-config,
   libsecret,
   rsync,
-  xcbuild,
   buildPackages,
   clang_20,
 }:
@@ -45,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     rsync
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    xcbuild
     buildPackages.cctools
     clang_20 # clang_21 breaks keytar, sqlite
   ];
