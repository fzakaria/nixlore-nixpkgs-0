From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_yaziPlugins.diff:_0-unstable-2026-07-01_=E2=86=92_0?= =?utf-8?q?-unstable-2026-07-22?=
Date: Thu, 23 Jul 2026 20:02:07 +0000
Message-ID: <544999.patch.07b25d7bdaa3@nixpkgs.nixlore.dev>
In-Reply-To: <544999@nixpkgs.nixlore.dev>
References: <544999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544999/commits/07b25d7bdaa301b3e9dbe4c14c0b4798ea488ede
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/65559fd3edc33cb0fd24ec92874c763fa5f68e3e...bbac5e75b22a2893ef7cdd2bd6814b15f2abb91e
---
 pkgs/by-name/ya/yazi/plugins/diff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/diff/default.nix b/pkgs/by-name/ya/yazi/plugins/diff/default.nix
index db59aea9290a..a843db3f498b 100644
--- a/pkgs/by-name/ya/yazi/plugins/diff/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/diff/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "diff.yazi";
-  version = "0-unstable-2026-07-01";
+  version = "0-unstable-2026-07-22";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "65559fd3edc33cb0fd24ec92874c763fa5f68e3e";
-    hash = "sha256-SLfwFGOcmlZIUqlSSMk7dEEUZQbKqPMidknS3vtFzPo=";
+    rev = "bbac5e75b22a2893ef7cdd2bd6814b15f2abb91e";
+    hash = "sha256-lio4pvrqK575q7M+GtRr/5EdA4h2J/7gIvXK8c5rq1U=";
   };
 
   meta = {
