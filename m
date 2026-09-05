From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vlc-bittorrent: pin libtorrent-rasterbar to 2.0
Date: Sat, 05 Sep 2026 16:06:10 +0000
Message-ID: <560248.patch.86461e2304c3@nixpkgs.nixlore.dev>
In-Reply-To: <560248@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248/commits/86461e2304c3e4743bafe51f15543e95de96ff73
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc-bittorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
index 15fafef463df..93e50bd1b332 100644
--- a/pkgs/by-name/vl/vlc-bittorrent/package.nix
+++ b/pkgs/by-name/vl/vlc-bittorrent/package.nix
@@ -4,7 +4,7 @@
   autoreconfHook,
   boost,
   fetchFromGitHub,
-  libtorrent-rasterbar,
+  libtorrent-rasterbar-2_0_x,
   libvlc,
   openssl,
   pkg-config,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    libtorrent-rasterbar
+    libtorrent-rasterbar-2_0_x
     libvlc
     openssl
   ];
