From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuck: xcbuild not required
Date: Tue, 24 Mar 2026 08:06:47 +0000
Message-ID: <502962.patch.59e03c4656e6@nixpkgs.nixlore.dev>
In-Reply-To: <502962@nixpkgs.nixlore.dev>
References: <502962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502962/commits/59e03c4656e6262ade93bdb22befb9911759c86e
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuck/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ch/chuck/package.nix b/pkgs/by-name/ch/chuck/package.nix
index d1a5e7919138..e6a59199d561 100644
--- a/pkgs/by-name/ch/chuck/package.nix
+++ b/pkgs/by-name/ch/chuck/package.nix
@@ -6,7 +6,6 @@
   flex,
   pkg-config,
   darwin,
-  xcbuild,
   libsndfile,
   alsa-lib,
   libjack2,
@@ -32,7 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.DarwinTools
-    xcbuild
   ];
 
   buildInputs = [
