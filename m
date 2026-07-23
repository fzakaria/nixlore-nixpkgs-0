From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libgaminggear: remove unused pcre dependency
Date: Thu, 23 Jul 2026 15:44:36 +0000
Message-ID: <544903.patch.da7a4d3487d6@nixpkgs.nixlore.dev>
In-Reply-To: <544903@nixpkgs.nixlore.dev>
References: <544903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544903/commits/da7a4d3487d6aeba877294ff1b128a50b270be07
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387

Validated using diffoscope, package output is identical with and without pcre apart from nix store hashes.
No mention of pcre in upstream sources.
---
 pkgs/by-name/li/libgaminggear/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libgaminggear/package.nix b/pkgs/by-name/li/libgaminggear/package.nix
index 30ad21ee8d29..ad8945f0f0f5 100644
--- a/pkgs/by-name/li/libgaminggear/package.nix
+++ b/pkgs/by-name/li/libgaminggear/package.nix
@@ -9,7 +9,6 @@
   gtk2,
   libcanberra,
   libnotify,
-  pcre,
   sqlite,
   libxdmcp,
   libpthread-stubs,
@@ -48,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk2
     libcanberra
     libnotify
-    pcre
     sqlite
     libxdmcp
     libpthread-stubs
