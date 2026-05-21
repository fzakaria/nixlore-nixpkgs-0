From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] varnish: 8.0.1 -> 8.0.2
Date: Thu, 21 May 2026 09:37:19 +0000
Message-ID: <522592.patch.e3fb530e1e6e@nixpkgs.nixlore.dev>
In-Reply-To: <522592@nixpkgs.nixlore.dev>
References: <522592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522592/commits/e3fb530e1e6ec66c7e1d8de8e60262132a6660a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes VSV00019

(cherry picked from commit 53f2c35ac8ced69f509d914b3e22012de9f72920)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index c7161853e6ac..4ff3cb412e49 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -129,7 +129,7 @@ in
   };
   # EOL 2026-09-15
   varnish80 = common {
-    version = "8.0.1";
-    hash = "sha256-n1oi1YrNvqw3GhY9683TYSG+XuS8hKoYfrfNDDGP5oI=";
+    version = "8.0.2";
+    hash = "sha256-yGCDuFBGPBiJmCmQncAs5miLKfyoCym6+PbixW6tMI8=";
   };
 }
