From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] docs: Update release notes with the changes
Date: Fri, 14 Nov 2025 20:45:39 +0000
Message-ID: <461699.patch.109cf1642f65@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/109cf1642f651019441e843cd5840114c9bd6181
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 6c126a48f7d3..d4ba5ca17587 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -174,6 +174,36 @@
 
 - `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
 
+- `cataclysmDDA` has been renamed to `cataclysmPackages`.
+
+- `cataclysmDDA.stable` has been renamed to `catclysm.dark-days-ahead`.
+
+- `cataclysmDDA.stable.curses` has been renamed to `cataclysmPackages.dark-days-ahead`.
+
+- `cataclysmDDA.stable.tiles` has been renamed to `cataclysmPackages.dark-days-ahead.withTiles`.
+
+- `cataclysmDDA.git` has been renamed to `cataclysmPackages.dark-days-ahead-unstable`.
+
+- `cataclysmDDA.git.curses` has been renamed to `cataclysmPackages.dark-days-ahead-unstable`.
+
+- `cataclysmDDA.git.tiles` has been renamed to `cataclysmPackages.dark-days-ahead-unstable.withTiles`.
+
+- `cataclysmDDA.buildMod` has been renamed to `cataclysmPackages.pkgs.buildMod`.
+
+- `cataclysmDDA.buildSoundPack` has been renamed to `cataclysmPackages.pkgs.buildSoundPack`.
+
+- `cataclysmDDA.buildTileSet` has been renamed to `cataclysmPackages.pkgs.buildTileSet`.
+
+- `cataclysmDDA.stable` has been renamed to `cataclysmPackages.dark-days-ahead`.
+
+- `cataclysmDDA.pkgs.tileset.UndeadPeople` has been renamed to `cataclysmPackages.pkgs.tileSets.undead-people`.
+
+- `cataclysmDDA.pkgs.mod` has been renamed to `cataclysmPackages.pkgs.mods`.
+
+- `cataclysmDDA.pkgs.soundpack` has been renamed to `cataclysmPackages.pkgs.soundPacks`.
+
+- `cataclysmDDA.pkgs.tileset` has been renamed to `cataclysmPackages.pkgs.tileSets`.
+
 - `fetchFromSavannah` is now deprecated and is expected to be fully removed in a future release. From now on, use `fetchgit` or a Savannah releases mirror when applicable.
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.05-lib-additions-improvements}
