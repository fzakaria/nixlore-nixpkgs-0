From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] soundsource: 5.8.10 -> 6.0.2
Date: Sat, 24 Jan 2026 03:49:47 +0000
Message-ID: <483261.patch.c96651cea1d5@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/c96651cea1d56d3308dc6bb24b9e2141db4149df
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundsource/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundsource/package.nix b/pkgs/by-name/so/soundsource/package.nix
index 216e75ef17cb..9657e11a93ca 100644
--- a/pkgs/by-name/so/soundsource/package.nix
+++ b/pkgs/by-name/so/soundsource/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "soundsource";
-  version = "5.8.10";
+  version = "6.0.2";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20251119083726/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
-    hash = "sha256-kIGpIxlX+qyiXeOWq9DjKLZL4fPZdgsro9P6SqrPQHo=";
+    url = "https://web.archive.org/web/20251220113913/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
+    hash = "sha256-tzgGUYaY6mIZXs3xxGC3b3AoJ/DcaESYr49zcDS7+Fo=";
   };
 
   dontUnpack = true;
