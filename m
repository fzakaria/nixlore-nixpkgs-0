From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfontenc: 1.1.9 -> 1.1.10
Date: Thu, 19 Nov 2026 15:04:10 +0000
Message-ID: <590490.patch.f95991057b10@nixpkgs.nixlore.dev>
In-Reply-To: <590490@nixpkgs.nixlore.dev>
References: <590490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590490/commits/f95991057b109bf798af627a4afa8ebb3b87e3f9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://lists.x.org/archives/xorg-announce/2026-November/003766.html
advisory: https://lists.x.org/archives/xorg-announce/2026-November/003765.html
---
 pkgs/by-name/li/libfontenc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfontenc/package.nix b/pkgs/by-name/li/libfontenc/package.nix
index e1a6168f0f21..46da2cbf31f4 100644
--- a/pkgs/by-name/li/libfontenc/package.nix
+++ b/pkgs/by-name/li/libfontenc/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfontenc";
-  version = "1.1.9";
+  version = "1.1.10";
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libfontenc-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nYOScFyxCAPV/h0n0jbLqz9mTiaEHOAZFru+Qwzyc+I=";
+    hash = "sha256-2qGGpJ48wrb8WFygmXE1Hm8BD2GKvGoWTtqC5C5KpNY=";
   };
 
   strictDeps = true;
