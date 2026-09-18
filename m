From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/52] rapid-photo-downloader: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:41 +0000
Message-ID: <564645.patch.24e04ec323a2@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/24e04ec323a251a7a20260a924a9175e6ef0876f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapid-photo-downloader/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index 084bdf38cbcc..af05574a9cd5 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -100,8 +100,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     export XDG_CACHE_HOME=$(mktemp -d)
   '';
 
-  strictDeps = true;
-
   preFixup = ''
     makeWrapperArgs+=(
       --set GI_TYPELIB_PATH "$GI_TYPELIB_PATH"
