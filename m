From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simh: bump to pcre2
Date: Sat, 06 Jun 2026 14:44:45 +0000
Message-ID: <528820.patch.7a3739e1350b@nixpkgs.nixlore.dev>
In-Reply-To: <528820@nixpkgs.nixlore.dev>
References: <528820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528820/commits/7a3739e1350b1e5a85aaca47c4ac7225b44a6859
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simh/package.nix b/pkgs/by-name/si/simh/package.nix
index 14d5e2d7457e..fb6081ea3be9 100644
--- a/pkgs/by-name/si/simh/package.nix
+++ b/pkgs/by-name/si/simh/package.nix
@@ -6,7 +6,7 @@
   SDL2_ttf,
   libpcap,
   vde2,
-  pcre,
+  pcre2,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     SDL2_ttf
     libpcap
     vde2
-    pcre
+    pcre2
   ];
 
   dontConfigure = true;
