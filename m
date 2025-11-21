From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] discord-ptb: 0.0.161 -> 0.0.167
Date: Fri, 21 Nov 2025 12:40:59 +0000
Message-ID: <463736.patch.76744cdccf14@nixpkgs.nixlore.dev>
In-Reply-To: <463736@nixpkgs.nixlore.dev>
References: <463736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463736/commits/76744cdccf14ea7bdeb97572c4589babf7055b36
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index e3d739739826..a48bfa0cdc23 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -25,11 +25,11 @@ let
         self = discord;
       };
       discord-ptb = rec {
-        version = "0.0.161";
+        version = "0.0.167";
 
         src = fetchurl {
           url = "https://ptb.dl2.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
-          hash = "sha256-pDWOnj8tQK9runi/QzcvEFbNGCwAb/gISM9LrLoTzxM=";
+          hash = "sha256-Q4IrmvoP//49GN2L9kRQ/zG28XjicJEXZpVG6RklFB8=";
         };
 
         branch = "ptb";
