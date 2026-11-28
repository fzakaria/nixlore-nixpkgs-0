From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coder: 2.38.8 -> 2.38.11
Date: Sat, 28 Nov 2026 23:02:18 +0000
Message-ID: <594771.patch.a2602116e880@nixpkgs.nixlore.dev>
In-Reply-To: <594771@nixpkgs.nixlore.dev>
References: <594771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594771/commits/a2602116e880ca09db76391253643b2420fe0a6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coder/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index 8a729bf52d83..5b518de6df3d 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -15,19 +15,19 @@ let
 
   channels = {
     stable = {
-      version = "2.38.8";
+      version = "2.38.11";
       hash = {
-        x86_64-linux = "sha256-jXV1A/lbeWlSgP1U6OnrW8dOmykAiWNw+zTi9bB4l2k=";
-        aarch64-linux = "sha256-RJ4HaSuOa+gRQGe0BllRLemmey/nKA2X1oCrf9kElZE=";
-        aarch64-darwin = "sha256-fInk74dJ0ScA2dmdW1nm4aSH0Z5UeqMIuORQnzY1lNU=";
+        x86_64-linux = "sha256-ZLcLT9GnJqx3squxcTlRrxpC0LNTimGZk+Zu236zxSw=";
+        aarch64-linux = "sha256-wyQ9NhMnDg331/8FaG8ASWqv2N6TRuoUU9GEmvmYHQY=";
+        aarch64-darwin = "sha256-PeayO3fgNDNh0Fv/miqFwxbtWaXRV2+Yjsr/GiTL7lA=";
       };
     };
     mainline = {
-      version = "2.39.4";
+      version = "2.39.5";
       hash = {
-        x86_64-linux = "sha256-tuopxRhURH51NLQ6sZ7M03484fZjk6Z8SsQlf3vf978=";
-        aarch64-linux = "sha256-iEOFsfxd1cqti6dWjGOVv93490pvuQFaQQovmFGjss8=";
-        aarch64-darwin = "sha256-kqX4P9zmDE7+0OtQ9uSeRCXur/btVWwJYMHbytF5SgI=";
+        x86_64-linux = "sha256-vied4H/SJbisl7ayNq+1GhCMnTISLNS5dXaZMPZUZVY=";
+        aarch64-linux = "sha256-oam9fyUN21SLtmO5JQ+T4W0mM1NhyPLvQ0aJaavjK5Y=";
+        aarch64-darwin = "sha256-mxT/f0UqsEneDjTTgmwwHbgVYRz0oc8Ho/hWVO1OIqI=";
       };
     };
   };
