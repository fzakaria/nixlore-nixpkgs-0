From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smuview: migrate to pcre2
Date: Wed, 17 Jun 2026 12:19:27 +0000
Message-ID: <532649.patch.c0b9fcbb1817@nixpkgs.nixlore.dev>
In-Reply-To: <532649@nixpkgs.nixlore.dev>
References: <532649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532649/commits/c0b9fcbb1817b122eb1b530c1fe3426c1299af6c
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/by-name/sm/smuview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smuview/package.nix b/pkgs/by-name/sm/smuview/package.nix
index be9d0d71195e..05a3dfd3afe0 100644
--- a/pkgs/by-name/sm/smuview/package.nix
+++ b/pkgs/by-name/sm/smuview/package.nix
@@ -14,7 +14,7 @@
   glibmm,
   python3,
   bluez,
-  pcre,
+  pcre2,
   libsForQt5,
   desktopToDarwinBundle,
   qt5,
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     hidapi
     glibmm
     python3
-    pcre
+    pcre2
     libsForQt5.qwt
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ bluez ];
