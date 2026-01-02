From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpvacious: 0.41 -> 0.42
Date: Fri, 02 Jan 2026 09:05:15 +0000
Message-ID: <476175.patch.bea2e51308f3@nixpkgs.nixlore.dev>
In-Reply-To: <476175@nixpkgs.nixlore.dev>
References: <476175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476175/commits/bea2e51308f378caf1d3043105f4ba59a7bb0255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpvacious.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpvacious.nix b/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
index a515da1d6fb4..6f1a4f586645 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
@@ -10,13 +10,13 @@
 
 buildLua rec {
   pname = "mpvacious";
-  version = "0.41";
+  version = "0.42";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "mpvacious";
     rev = "v${version}";
-    sha256 = "sha256-bOW9hKDZ+S+/MJmZHN6N5rcZ9h6/s0bSPagYV7Zc2Yo=";
+    sha256 = "sha256-26GbP969b6aT6UyYDYyC01QjAnIY4wUHqGUaXBaHQZo=";
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
