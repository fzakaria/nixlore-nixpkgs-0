From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_yaziPlugins.yafg:_0-unstable-2026-05-06_=E2=86=92_0?= =?utf-8?q?-unstable-2026-09-01?=
Date: Thu, 03 Sep 2026 09:35:18 +0000
Message-ID: <559469.patch.dfd59fe66693@nixpkgs.nixlore.dev>
In-Reply-To: <559469@nixpkgs.nixlore.dev>
References: <559469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559469/commits/dfd59fe666933c2512859f27b3c53c5715a6dfa6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/yafg.yazi/compare/e6ba85125bfa4e3a60ef28b70949299712103b2a...bd03a32e7de7c718c966e21f800c23bd26b717cb
---
 pkgs/by-name/ya/yazi/plugins/yafg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
index d9ad954d73d2..4a049a9f3d11 100644
--- a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "yafg.yazi";
-  version = "0-unstable-2026-05-06";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "yafg.yazi";
-    rev = "e6ba85125bfa4e3a60ef28b70949299712103b2a";
-    hash = "sha256-IKQscTTirtfbsXKzCmaokPDrQZqXa4MSY2+6DbEQluU=";
+    rev = "bd03a32e7de7c718c966e21f800c23bd26b717cb";
+    hash = "sha256-8LKyY0GpvcOlWavcaWKfvh/nQzcHMrnLeoStRGHCXrk=";
   };
 
   meta = {
