From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.52.0-unstable-2026-09-08 -> 0.52.0-unstable-2026-10-07
Date: Fri, 09 Oct 2026 05:49:55 +0000
Message-ID: <572008.patch.a681d75cd5ed@nixpkgs.nixlore.dev>
In-Reply-To: <572008@nixpkgs.nixlore.dev>
References: <572008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572008/commits/a681d75cd5ed191f74d3c4bdd2fcffd41be58806
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 22fb7ef80906..03175143a56b 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.52.0-unstable-2026-09-08";
+  version = "0.52.0-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "14e1b4edf53a66ee5d9fdb0c584d6d564cd27ac4";
-    hash = "sha256-Qy4G3uCC3p/VmolTzl7b5p9HLw2QXvl51jAJMIElBXQ=";
+    rev = "cad006c8606165e13411713c06b6846a00f6c4de";
+    hash = "sha256-lKKjNSfQjs+UOLzAn2BioXaa4vjkJWCH8w+CEO1sdhU=";
   };
 
   # We don't want text files in bindir
