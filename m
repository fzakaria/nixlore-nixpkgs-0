From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_yaziPlugins.gvfs:_0-unstable-2026-07-23_=E2=86=92_0?= =?utf-8?q?-unstable-2026-07-31?=
Date: Wed, 05 Aug 2026 17:26:34 +0000
Message-ID: <549600.patch.738f4b5a3ad4@nixpkgs.nixlore.dev>
In-Reply-To: <549600@nixpkgs.nixlore.dev>
References: <549600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549600/commits/738f4b5a3ad47056f21c62e82626cfae6db89bbc
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/gvfs.yazi/compare/364b0a811d722a1fdb3c2bde36aa640591437967...cb7084d4bb0a72e4d3db8ff02eab1e5fbb358144
---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
index b0733c7067ca..6ea15f8db8fe 100644
--- a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "gvfs.yazi";
-  version = "0-unstable-2026-07-23";
+  version = "0-unstable-2026-07-31";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "gvfs.yazi";
-    rev = "364b0a811d722a1fdb3c2bde36aa640591437967";
-    hash = "sha256-bQDcT04m1WvMRCiVIyer4WHgjYMaamMfolmH49lVSig=";
+    rev = "cb7084d4bb0a72e4d3db8ff02eab1e5fbb358144";
+    hash = "sha256-GpcCITgdwn8pQHGPRHWeDwGkI1l9vwafmSSCIIIVvoQ=";
   };
 
   meta = {
