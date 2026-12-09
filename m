From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrack: fix license
Date: Wed, 09 Dec 2026 18:48:48 +0000
Message-ID: <599972.patch.1a7f06fad2b1@nixpkgs.nixlore.dev>
In-Reply-To: <599972@nixpkgs.nixlore.dev>
References: <599972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599972/commits/1a7f06fad2b1d174ce1504ea8844127f7e6ef2fb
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
index e50ff6c60c5f..232d7dc49ce3 100644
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
