From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrack: fix license
Date: Wed, 09 Dec 2026 18:48:59 +0000
Message-ID: <599973.patch.c5d3872ebd91@nixpkgs.nixlore.dev>
In-Reply-To: <599973@nixpkgs.nixlore.dev>
References: <599973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599973/commits/c5d3872ebd91cc404c4940b09fc6d851201039d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each file's comment header says GPL-2.0-or-later; the COPYING file
just incorrectly includes the Lesser GPL.

(cherry picked from commit 85a120cfe9ae9f535b22b3123cf66fa61cd26a29)
---
 pkgs/by-name/tc/tcptrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcptrack/package.nix b/pkgs/by-name/tc/tcptrack/package.nix
index 55b1b2201fa3..e47c70e69c58 100644
--- a/pkgs/by-name/tc/tcptrack/package.nix
+++ b/pkgs/by-name/tc/tcptrack/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs.src.meta) homepage;
     description = "libpcap based program for live TCP connection monitoring";
     mainProgram = "tcptrack";
-    license = lib.licenses.lgpl21;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.bjornfor ];
   };
