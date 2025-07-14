From: "famfo" <famfo@famfo.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: remove broken/outdated GNOME mirrors
Date: Mon, 14 Jul 2025 13:39:45 +0000
Message-ID: <425100.patch.7b40ca82b0b1@nixpkgs.nixlore.dev>
In-Reply-To: <425100@nixpkgs.nixlore.dev>
References: <425100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425100/commits/7b40ca82b0b188e78727319586a60d011848083f
X-GitHub-Login: famfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ftp.belnet.be is outdated
- ftp.acc.umu.se returns a 403
- fr2.rpmfind.net is outdated
- ftp.nara.wide.ad.jp is outdated
- ftp.cse.buffalo.edu is unresponsive
---
 pkgs/build-support/fetchurl/mirrors.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 731ad0104206..7e51efed66ac 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -69,12 +69,6 @@
   gnome = [
     # This one redirects to some mirror closeby, so it should be all you need
     "https://download.gnome.org/"
-
-    "https://fr2.rpmfind.net/linux/gnome.org/"
-    "https://ftp.acc.umu.se/pub/GNOME/"
-    "https://ftp.belnet.be/mirror/ftp.gnome.org/"
-    "ftp://ftp.cse.buffalo.edu/pub/Gnome/"
-    "ftp://ftp.nara.wide.ad.jp/pub/X11/GNOME/"
   ];
 
   # GNU (https://www.gnu.org/prep/ftp.html)
