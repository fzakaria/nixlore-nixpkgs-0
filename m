From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: ffmpeg_8-headless -> ffmpeg_9-headless
Date: Mon, 02 Nov 2026 19:44:33 +0000
Message-ID: <582378.patch.37f23dbf0261@nixpkgs.nixlore.dev>
In-Reply-To: <582378@nixpkgs.nixlore.dev>
References: <582378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582378/commits/37f23dbf02619cd1f209f5a597809d74fe952734
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index e57dfde709ec..d115a4553966 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -6,7 +6,7 @@
   callPackage,
   nodejs_24,
   nodejs-slim_24,
-  ffmpeg_8-headless,
+  ffmpeg_9-headless,
   nunicode,
   sqlite,
   typescript_5,
@@ -53,10 +53,10 @@ buildNpmPackage (finalAttrs: {
   makeWrapperArgs = [
     "--set"
     "FFMPEG_PATH"
-    (lib.getExe ffmpeg_8-headless)
+    (lib.getExe ffmpeg_9-headless)
     "--set"
     "FFPROBE_PATH"
-    (lib.getExe' ffmpeg_8-headless "ffprobe")
+    (lib.getExe' ffmpeg_9-headless "ffprobe")
     "--set"
     "NODE_ENV"
     "production"
