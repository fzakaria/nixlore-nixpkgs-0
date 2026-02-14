From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: update on 2026-02-14
Date: Sat, 14 Feb 2026 21:04:07 +0000
Message-ID: <490505.patch.53788951de24@nixpkgs.nixlore.dev>
In-Reply-To: <490505@nixpkgs.nixlore.dev>
References: <490505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490505/commits/53788951de24e7b54578471e5f1a5351df5d0ec6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mediainfo: 25.5.31-unstable-2026-01-27 → 25.5.31-unstable-2026-02-12
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/dc61636816e3f44bacacd6f2936f2588980d75fe...8ab04b24595e0ba14a815d0596baa6c70986ccc4
- rich-preview: 0-unstable-2026-01-05 → 0-unstable-2026-02-11
  Compare: https://github.com/AnirudhG07/rich-preview.yazi/compare/573b275fc0065eea3e8aa2afd07ad59e56ceff57...7d616ad88498747b46124f32a35847324862cd83

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix    | 6 +++---
 pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index e7581f8f1d02..f0d8629268b5 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "25.5.31-unstable-2026-01-27";
+  version = "25.5.31-unstable-2026-02-12";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "dc61636816e3f44bacacd6f2936f2588980d75fe";
-    hash = "sha256-sNr5eW1K2r4NFvheEJ8UuYhVqCBqrXQQvRe1dBbAwas=";
+    rev = "8ab04b24595e0ba14a815d0596baa6c70986ccc4";
+    hash = "sha256-6mYZba/fF5G81FqAB4dJ7hLwIV7GFh+/yA0eyX+vB6Q=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix b/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix
index 8d2462fc5ec7..c51a78ed5c10 100644
--- a/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "rich-preview.yazi";
-  version = "0-unstable-2026-01-05";
+  version = "0-unstable-2026-02-11";
 
   src = fetchFromGitHub {
     owner = "AnirudhG07";
     repo = "rich-preview.yazi";
-    rev = "573b275fc0065eea3e8aa2afd07ad59e56ceff57";
-    hash = "sha256-Nla6KUHmdpW4trejrBTrh8jSDi5cu2fIGls24Cfy3pc=";
+    rev = "7d616ad88498747b46124f32a35847324862cd83";
+    hash = "sha256-KHmjff7tHFLkPqOs8IdWQ0mCliSZn/mIKYof+ulnddk=";
   };
 
   meta = {
