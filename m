From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 24.1.10 -> 24.1.12
Date: Tue, 02 Jun 2026 03:42:36 +0000
Message-ID: <526962.patch.82cef6098aa9@nixpkgs.nixlore.dev>
In-Reply-To: <526962@nixpkgs.nixlore.dev>
References: <526962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526962/commits/82cef6098aa9695789ee197a4691077024a11915
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement (24.1.11): https://lists.x.org/archives/xorg-announce/2026-April/003697.html
announcement (24.1.12): https://lists.x.org/archives/xorg-announce/2026-June/003704.html
advisory: https://lists.x.org/archives/xorg-announce/2026-June/003702.html

Not-cherry-picked-because: package moved to by-name on unstable
---
 pkgs/servers/x11/xorg/xwayland.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index 608fdf22f274..3b60855ecd8f 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -54,11 +54,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xwayland";
-  version = "24.1.10";
+  version = "24.1.12";
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/${pname}-${version}.tar.xz";
-    hash = "sha256-RZdivo6gRslDhmh9d6h63WBzhovuFPApE+r+u5RbeqA=";
+    hash = "sha256-bfAsURuSwbmEhzTZ0bA6TCT4N1ujytpE6WhKIbX3jiE=";
   };
 
   postPatch = ''
