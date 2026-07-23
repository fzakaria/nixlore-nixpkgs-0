From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lxqt.obconf-qt: remove unused pcre dependency
Date: Thu, 23 Jul 2026 15:44:37 +0000
Message-ID: <544903.patch.fd114c9eb10f@nixpkgs.nixlore.dev>
In-Reply-To: <544903@nixpkgs.nixlore.dev>
References: <544903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544903/commits/fd114c9eb10f75264061b77ccedfe2d3d1038766
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387

Validated using diffoscope, package output is identical with and without pcre apart from nix store hashes.
No mention of pcre in upstream sources.
---
 pkgs/desktops/lxqt/obconf-qt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
index 31f2ef03909e..e6ffaf0b2f76 100644
--- a/pkgs/desktops/lxqt/obconf-qt/default.nix
+++ b/pkgs/desktops/lxqt/obconf-qt/default.nix
@@ -8,7 +8,6 @@
   libpthread-stubs,
   lxqt-build-tools,
   openbox,
-  pcre,
   pkg-config,
   qtbase,
   qttools,
@@ -41,7 +40,6 @@ stdenv.mkDerivation rec {
     libxdmcp
     libpthread-stubs
     openbox
-    pcre
     qtbase
     qtwayland
   ];
