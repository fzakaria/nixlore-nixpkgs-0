From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.twitch-chat: 0-unstable-2025-05-15 -> 0-unstable-2026-06-13
Date: Sun, 14 Jun 2026 12:59:48 +0000
Message-ID: <531652.patch.6a5251ade3c4@nixpkgs.nixlore.dev>
In-Reply-To: <531652@nixpkgs.nixlore.dev>
References: <531652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531652/commits/6a5251ade3c4d0f39ac327d09c2605fadb8c1d42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/twitch-chat.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix b/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
index 42358a60e6e4..33fb7d229737 100644
--- a/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
+++ b/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
@@ -7,13 +7,13 @@
 }:
 buildLua {
   pname = "twitch-chat";
-  version = "0-unstable-2025-05-15";
+  version = "0-unstable-2026-06-13";
 
   src = fetchFromGitHub {
     owner = "CrendKing";
     repo = "mpv-twitch-chat";
-    rev = "4d88ac12c843da0e916b0ed1df4d087a3418501b";
-    hash = "sha256-owU0F976K4CX0kKYoRbdtz/sqCvd8kw2LqItEgY25gE=";
+    rev = "1e9d2dfcd8ab9c343cc6a3c55363994dbafe5b58";
+    hash = "sha256-vtv5YZO7qROhUL3TKCKaNfvv1uCjQv9kvfo7sno24BE=";
 
     postFetch = "rm $out/screenshot.webp";
   };
