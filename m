From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.youtube-chat: fix version
Date: Sun, 27 Sep 2026 00:06:04 +0000
Message-ID: <567287.patch.941cca3c744c@nixpkgs.nixlore.dev>
In-Reply-To: <567287@nixpkgs.nixlore.dev>
References: <567287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567287/commits/941cca3c744c32dfcf5cb5bc6807137b45c8cfb4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/youtube-chat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix b/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix
index d621b92989da..84f0d09ff158 100644
--- a/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix
+++ b/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix
@@ -7,7 +7,7 @@
 
 buildLua {
   pname = "youtube-chat";
-  version = "unstable-2024-06-08";
+  version = "0-unstable-2024-06-08";
 
   src = fetchFromGitHub {
     owner = "BanchouBoo";
