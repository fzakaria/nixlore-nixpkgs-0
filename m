From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: 217.4.4417 -> 246.4.3513
Date: Thu, 09 Apr 2026 00:16:45 +0000
Message-ID: <508127.patch.0efa12058462@nixpkgs.nixlore.dev>
In-Reply-To: <508127@nixpkgs.nixlore.dev>
References: <508127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508127/commits/0efa12058462955d5351c69ae053dd59664fca97
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8311b2bc0e64eb6f239765ee9a433b491cad44ac)
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index e2e03f4b8b63..d7093ba2a4cf 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -11,7 +11,7 @@
 let
   version =
     {
-      x86_64-linux = "217.4.4417";
+      x86_64-linux = "246.4.3513";
       i686-linux = "206.3.6386";
     }
     .${stdenv.hostPlatform.system} or "";
