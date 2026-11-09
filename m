From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_yaziPlugins.mount:_0-unstable-2026-10-23_=E2=86=92_?= =?utf-8?q?0-unstable-2026-11-01?=
Date: Mon, 09 Nov 2026 16:19:05 +0000
Message-ID: <585556.patch.3af621254444@nixpkgs.nixlore.dev>
In-Reply-To: <585556@nixpkgs.nixlore.dev>
References: <585556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585556/commits/3af621254444cb9bd6bbf18320ed3635445acf04
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/e0bbd205de9759e7aa81857e1ff616eb5123e305...25d992d7de29a6fbaeff8d3b27007a33225cd118
---
 pkgs/by-name/ya/yazi/plugins/mount/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mount/default.nix b/pkgs/by-name/ya/yazi/plugins/mount/default.nix
index 503dcea0259f..b297dc91edf1 100644
--- a/pkgs/by-name/ya/yazi/plugins/mount/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mount/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mount.yazi";
-  version = "0-unstable-2026-10-23";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "e0bbd205de9759e7aa81857e1ff616eb5123e305";
-    hash = "sha256-H/4Oi/D2M/aDEk/AourPURxfhoMxSm5UjaRgpeXrQ1Q=";
+    rev = "25d992d7de29a6fbaeff8d3b27007a33225cd118";
+    hash = "sha256-ihkKeOQ7HG/oS1DSYLDOifmhzY9nqEu6xC+DtrpzR3w=";
   };
 
   meta = {
