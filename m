From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.skipsilence: 0-unstable-2025-08-03 -> 0-unstable-2025-09-06
Date: Sun, 07 Sep 2025 02:31:38 +0000
Message-ID: <440807.patch.ecc91bddfe2a@nixpkgs.nixlore.dev>
In-Reply-To: <440807@nixpkgs.nixlore.dev>
References: <440807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440807/commits/ecc91bddfe2a05c10434812a0725882443d2e73f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/skipsilence.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/skipsilence.nix b/pkgs/applications/video/mpv/scripts/skipsilence.nix
index 7b672fa25ec3..b872bd8ff478 100644
--- a/pkgs/applications/video/mpv/scripts/skipsilence.nix
+++ b/pkgs/applications/video/mpv/scripts/skipsilence.nix
@@ -7,13 +7,13 @@
 
 buildLua {
   pname = "mpv-skipsilence";
-  version = "0-unstable-2025-08-03";
+  version = "0-unstable-2025-09-06";
 
   src = fetchFromGitHub {
     owner = "ferreum";
     repo = "mpv-skipsilence";
-    rev = "42e511c52c68c1aa9678e18caea41e43eee9149b";
-    hash = "sha256-+sOMWFFumJUk5gFE1iCTvWub3PWzYOkulXJLCGS4fYA=";
+    rev = "75e1334e513682f0ece6790c614c1fcbd82257cc";
+    hash = "sha256-XmrVZRJAQctIiuznw/fQzs+9+QKOyTnJI2JOEWBWnVA=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
