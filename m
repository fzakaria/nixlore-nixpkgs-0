From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] openscap: drop dependency on gnome2.ORBit2
Date: Thu, 23 Jul 2026 14:52:38 +0000
Message-ID: <544888.patch.6d488f64569c@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/6d488f64569cc7b0ce5fc5c886c4afa0a0f6fe38
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't seem to be used at all upstream (can't find any reference
via code search) and the package builds fine without it.
---
 pkgs/by-name/op/openscap/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 8a72586f1dce..ed93ff9fcb87 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -29,7 +29,6 @@
   makeWrapper,
   rpm,
   system-sendmail,
-  gnome2,
   curl,
   procps,
   systemd,
@@ -95,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
       libsepol
       curl
       glib
-      gnome2.ORBit2
       opendbx
     ];
 
