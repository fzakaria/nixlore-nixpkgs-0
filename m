From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.2.948 -> 4.2.957
Date: Sat, 04 Jul 2026 22:25:38 +0000
Message-ID: <538515.patch.2241e00b8122@nixpkgs.nixlore.dev>
In-Reply-To: <538515@nixpkgs.nixlore.dev>
References: <538515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538515/commits/2241e00b81228d2ce7101589c2810de482cc6ab6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 043748aee6b2..23af3cace5f0 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -10,10 +10,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.2.948";
+  version = "4.2.957";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-    hash = "sha256-MvfQSCV8b5aOeOSlTnRlOupzg+wmHhG0hGWznwCx0Yc=";
+    hash = "sha256-wUGUwWopQ8ox2+UP5hXIIF2XVLQmZyhfb712S8JjTGk=";
   };
   appimageContents = appimageTools.extract {
     inherit pname version src;
