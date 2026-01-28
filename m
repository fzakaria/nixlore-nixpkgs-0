From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpvacious: 0.42 -> 26.1.26.0
Date: Wed, 28 Jan 2026 10:35:22 +0000
Message-ID: <484683.patch.91e77f6b05e5@nixpkgs.nixlore.dev>
In-Reply-To: <484683@nixpkgs.nixlore.dev>
References: <484683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484683/commits/91e77f6b05e5ca4af9907e99a1ba07af89774b1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpvacious.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpvacious.nix b/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
index 6f1a4f586645..6ab3ae4222d1 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
@@ -10,13 +10,13 @@
 
 buildLua rec {
   pname = "mpvacious";
-  version = "0.42";
+  version = "26.1.26.0";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "mpvacious";
     rev = "v${version}";
-    sha256 = "sha256-26GbP969b6aT6UyYDYyC01QjAnIY4wUHqGUaXBaHQZo=";
+    sha256 = "sha256-I0h9tf1pwCkWPn/6t2mxhe4MPx6GsPR+F5F29NAgdXI=";
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
