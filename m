From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] deluge: pin libtorrent-rasterbar to 2.0
Date: Sat, 05 Sep 2026 16:06:08 +0000
Message-ID: <560248.patch.e7badd880113@nixpkgs.nixlore.dev>
In-Reply-To: <560248@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248/commits/e7badd88011376c73b7134a4e33126394d479435
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/deluge/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 69480e853644..5c196c423b4a 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchurl,
   intltool,
-  libtorrent-rasterbar,
+  libtorrent-rasterbar-2_0_x,
   python3Packages,
   gtk3,
   libappindicator,
@@ -45,8 +45,8 @@ let
           pyxdg
           pyopenssl
           service-identity
-          libtorrent-rasterbar.dev
-          libtorrent-rasterbar.python
+          libtorrent-rasterbar-2_0_x.dev
+          libtorrent-rasterbar-2_0_x.python
           # pkg_resources was removed in setuptools>=82; deluge 2.2.0 still uses it
           # standard-pkg-resources is an independent PyPI redistribution providing it
           # TODO: remove once deluge migrates off pkg_resources
