From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.listenbrainz-daily-playlist: 5.0.2 -> 6.0.0
Date: Sat, 15 Aug 2026 10:16:11 +0000
Message-ID: <552938.patch.7268f9331c34@nixpkgs.nixlore.dev>
In-Reply-To: <552938@nixpkgs.nixlore.dev>
References: <552938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552938/commits/7268f9331c34d0d036775af4d1267077eed45a3e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba31f6a0e3d10c722694b9da291df379244abcde)
---
 .../plugins/listenbrainz-daily-playlist/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
index ae2fc72d2e33..9023735ac6f3 100644
--- a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
@@ -5,16 +5,16 @@
 }:
 buildNavidromePlugin rec {
   pname = "listenbrainz-daily-playlist";
-  version = "5.0.2";
+  version = "6.0.0";
 
   src = pkgs.fetchFromGitHub {
     owner = "kgarner7";
     repo = "navidrome-listenbrainz-daily-playlist";
     tag = "v${version}";
-    hash = "sha256-DsbnTu+Xi9pAG9fKgtlixxrd3od41TTeZ1hdjyEyGnk=";
+    hash = "sha256-Pzn6KwYzaCNGRH93lR4wfVnTiFr2zo8J2DAAZd41oas=";
   };
 
-  vendorHash = "sha256-zCKLwS85+aC4jfRcC2SjKGK/OYjW+izIhKKKLxNroQg=";
+  vendorHash = "sha256-wvRQjLom1ZmDabsPwin5uiR8ggSDWBrEvaFljuUd/bo=";
 
   meta = {
     description = "fetch daily/weekly playlists from ListenBrainz";
