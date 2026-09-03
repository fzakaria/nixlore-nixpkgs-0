From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_yaziPlugins.mediainfo:_0-unstable-2026-08-23_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-31?=
Date: Thu, 03 Sep 2026 09:35:17 +0000
Message-ID: <559469.patch.de313aeea69c@nixpkgs.nixlore.dev>
In-Reply-To: <559469@nixpkgs.nixlore.dev>
References: <559469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559469/commits/de313aeea69c18505ea88a48ac4d84589ecf3269
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/73a36587bd896a20a0c84c0b79b341a0cb7e7b92...d2dd310bfbc3a819acf1c9c9c32f402ab6774d3a
---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index b2600757e674..059f34fd1885 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "73a36587bd896a20a0c84c0b79b341a0cb7e7b92";
-    hash = "sha256-cdIVIqVxsr+V1I/pqAhr2dxfujTL/de7DFTAOd2jfUk=";
+    rev = "d2dd310bfbc3a819acf1c9c9c32f402ab6774d3a";
+    hash = "sha256-nmhn2lcs5F+MRlmqBPbsU74NNiO0Y0Js4YEjRfD9IPE=";
   };
 
   meta = {
