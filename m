From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librespot-ma,go-librespot: remove emilylange from maintainers
Date: Mon, 28 Sep 2026 15:35:03 +0000
Message-ID: <567915.patch.509e0949d24e@nixpkgs.nixlore.dev>
In-Reply-To: <567915@nixpkgs.nixlore.dev>
References: <567915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567915/commits/509e0949d24e9b7048849dd51c78884c8c631b0c
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages are dependencies of music-assistant, which I stopped
maintaining in 77b64b02dbdaf70f24467e0c81cdcb8013cff0cc
---
 pkgs/by-name/go/go-librespot/package.nix | 1 -
 pkgs/by-name/li/librespot-ma/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/go/go-librespot/package.nix b/pkgs/by-name/go/go-librespot/package.nix
index bf87402a161d..8af2bdf9730c 100644
--- a/pkgs/by-name/go/go-librespot/package.nix
+++ b/pkgs/by-name/go/go-librespot/package.nix
@@ -56,7 +56,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       sweenu
-      emilylange
     ];
   };
 })
diff --git a/pkgs/by-name/li/librespot-ma/package.nix b/pkgs/by-name/li/librespot-ma/package.nix
index 83f0c936bff8..cae15d4ce400 100644
--- a/pkgs/by-name/li/librespot-ma/package.nix
+++ b/pkgs/by-name/li/librespot-ma/package.nix
@@ -31,7 +31,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sweenu
-      emilylange
     ];
     mainProgram = "librespot";
     platforms = lib.platforms.linux;
