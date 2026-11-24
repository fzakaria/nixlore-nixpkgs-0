From: "Zax71" <67716263+zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josm: 19678 -> 19700
Date: Tue, 24 Nov 2026 00:19:50 +0000
Message-ID: <592346.patch.f0cb1b82de98@nixpkgs.nixlore.dev>
In-Reply-To: <592346@nixpkgs.nixlore.dev>
References: <592346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592346/commits/f0cb1b82de9875c5bdc9d7876b1f8d76e16b0300
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/josm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index 3690d318d689..b4f30efbcd55 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -12,15 +12,15 @@
 }:
 let
   pname = "josm";
-  version = "19678";
+  version = "19700";
   srcs = {
     jar = fetchurl {
       url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
-      hash = "sha256-m64rKxBQAuSpSEQafopfpMGE98/d0DHZpk0YqNbWRf0=";
+      hash = "sha256-s196GTMma5MavZvs4H08LsSaJnr0ca6l5wsK0Jwt7kY=";
     };
     macosx = fetchurl {
-      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java21.zip";
-      hash = "sha256-gXHfIZQplUJAUR45ICrP0ZoAsB5m38hUGqdGXgbC0Ow=";
+      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java25.zip";
+      hash = "sha256-b355W3thp+qTpM73aTEQlMbBG9Q4dtj9RxB2pxAlJPQ=";
     };
     pkg = fetchsvn {
       url = "https://josm.openstreetmap.de/svn/trunk/native/linux/tested";
