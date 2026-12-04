From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: Restore upstream app bundle name "iTerm.app"
Date: Fri, 04 Dec 2026 22:03:07 +0000
Message-ID: <597686.patch.9534807eacde@nixpkgs.nixlore.dev>
In-Reply-To: <597686@nixpkgs.nixlore.dev>
References: <597686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597686/commits/9534807eacde5c299d6bfae33a9232fc172229db
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 3bfb6c38b830..70740bd93d84 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    APP_DIR="$out/Applications/iTerm2.app"
+    APP_DIR="$out/Applications/iTerm.app"
     mkdir -p "$APP_DIR"
     cp -r . "$APP_DIR"
     mkdir -p "$out/bin"
