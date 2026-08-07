From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxfont_2: 2.0.8 -> 2.0.9
Date: Fri, 07 Aug 2026 08:42:30 +0000
Message-ID: <550123.patch.ad1d399557b1@nixpkgs.nixlore.dev>
In-Reply-To: <550123@nixpkgs.nixlore.dev>
References: <550123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550123/commits/ad1d399557b1ab7b69e6be514bc46e93cd7222e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2026-59679 CVE-2026-44950
https://lists.x.org/archives/xorg-announce/2026-August/003734.html
https://lists.x.org/archives/xorg-announce/2026-August/003735.html
(cherry picked from commit 548c156f109369c0f9334be3a9da4160d96db752)
---
 pkgs/by-name/li/libxfont_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxfont_2/package.nix b/pkgs/by-name/li/libxfont_2/package.nix
index 0156515019d1..beb3abd0d329 100644
--- a/pkgs/by-name/li/libxfont_2/package.nix
+++ b/pkgs/by-name/li/libxfont_2/package.nix
@@ -15,7 +15,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxfont_2";
-  version = "2.0.8";
+  version = "2.0.9";
 
   outputs = [
     "out"
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXfont2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-9VbA4Qk6TmkRzJC8SxBtIBkC7hh/10ryBv8WL35qJNU=";
+    hash = "sha256-8EKjcGZoFee5Qem3AZAkdVvRxsKVSvv6UVrzeCUXmeI=";
   };
 
   strictDeps = true;
