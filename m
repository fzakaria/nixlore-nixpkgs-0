From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/77] sunshine: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:54 +0000
Message-ID: <541166.patch.ecd27fca3e4c@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/ecd27fca3e4c8945044ffa34a069b87f64e73405
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/updater.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/su/sunshine/updater.sh b/pkgs/by-name/su/sunshine/updater.sh
index 99e063be5310..96c293699844 100755
--- a/pkgs/by-name/su/sunshine/updater.sh
+++ b/pkgs/by-name/su/sunshine/updater.sh
@@ -96,7 +96,6 @@ ffmpeg_url() {
 declare -A ffmpeg_arch=(
     [x86_64-linux]=Linux-x86_64
     [aarch64-linux]=Linux-aarch64
-    [x86_64-darwin]=Darwin-x86_64
     [aarch64-darwin]=Darwin-arm64
 )
 
