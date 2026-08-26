From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zotero: remove upstreamed patch segment
Date: Wed, 26 Aug 2026 15:11:53 +0000
Message-ID: <556757.patch.9513bcd92e72@nixpkgs.nixlore.dev>
In-Reply-To: <556757@nixpkgs.nixlore.dev>
References: <556757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556757/commits/9513bcd92e7288c67d73b8600c0ead085b2b3da0
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/build-fixes.patch | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/build-fixes.patch b/pkgs/by-name/zo/zotero/build-fixes.patch
index 73854217084a..a73720f012a6 100644
--- a/pkgs/by-name/zo/zotero/build-fixes.patch
+++ b/pkgs/by-name/zo/zotero/build-fixes.patch
@@ -26,11 +26,3 @@ index de092bde16..2e58b687e7 100755
  
  		# Copy app files
  		rsync -a "$base_dir/" "$APPDIR/"
-@@ -1041,6 +1031,7 @@ if [ $BUILD_LINUX == 1 ]; then
- 		cp -RH "$CALLDIR/modules/zotero-libreoffice-integration/install" "$APPDIR/integration/libreoffice"
- 		
- 		# Copy icons
-+		mkdir -p "$APPDIR/icons/"
- 		cp "$CALLDIR/linux/icons/icon32.png" "$APPDIR/icons/"
- 		cp "$CALLDIR/linux/icons/icon64.png" "$APPDIR/icons/"
- 		cp "$CALLDIR/linux/icons/icon128.png" "$APPDIR/icons/"
