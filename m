From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] varnish: 8.0.1 -> 8.0.2
Date: Tue, 19 May 2026 20:16:27 +0000
Message-ID: <522046.patch.53f2c35ac8ce@nixpkgs.nixlore.dev>
In-Reply-To: <522046@nixpkgs.nixlore.dev>
References: <522046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522046/commits/53f2c35ac8ced69f509d914b3e22012de9f72920
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes VSV00019
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 3c0adb9d335e..14b9ccde0eb6 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -159,7 +159,7 @@ in
   };
   # EOL 2026-09-15
   varnish80 = common {
-    version = "8.0.1";
-    hash = "sha256-n1oi1YrNvqw3GhY9683TYSG+XuS8hKoYfrfNDDGP5oI=";
+    version = "8.0.2";
+    hash = "sha256-yGCDuFBGPBiJmCmQncAs5miLKfyoCym6+PbixW6tMI8=";
   };
 }
